From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.runtype: init at 0.5.3
Date: Sat, 25 Apr 2026 16:55:45 +0000
Message-ID: <513379.rc3142273799@nixpkgs.nixlore.dev>
In-Reply-To: <513379.patch.f448d919d745@nixpkgs.nixlore.dev>
References: <513379@nixpkgs.nixlore.dev> <513379.patch.f448d919d745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513379#discussion_r3142273799
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runtype/default.nix b/pkgs/development/python-modules/runtype/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  name = "runtype";
> +  version = "0.5.3";
> +  src = fetchFromGitHub {
> +    owner = "erezsh";
> +    repo = "runtype";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-HGYQsunqewuxmdj9kaRZDZxUOf6hRqBySCq4bdxQ3v4=";

```suggestion
    hash = "sha256-HGYQsunqewuxmdj9kaRZDZxUOf6hRqBySCq4bdxQ3v4=";
```
