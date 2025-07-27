From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: init at 0.17.1
Date: Sun, 27 Jul 2025 15:53:12 +0000
Message-ID: <428681.rc2234039482@nixpkgs.nixlore.dev>
In-Reply-To: <428681.patch.fbae6414248d@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev> <428681.patch.fbae6414248d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681#discussion_r2234039482
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocmd/default.nix b/pkgs/development/python-modules/aiocmd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  name = "aiocmd";
> +  version = "v0.1.5";
> +  src = fetchFromGitHub {
> +    owner = "KimiNewt";
> +    repo = "aiocmd";
> +    rev = version;

```suggestion
  version = "0.1.5";
  src = fetchFromGitHub {
    owner = "KimiNewt";
    repo = "aiocmd";
    tag = "v${version}";
```
