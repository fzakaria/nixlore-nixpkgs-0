From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] humanshell: init at 1.0.0
Date: Mon, 29 Sep 2025 13:22:06 +0000
Message-ID: <447172.rc2387938710@nixpkgs.nixlore.dev>
In-Reply-To: <447172.patch.e4dec33e221d@nixpkgs.nixlore.dev>
References: <447172@nixpkgs.nixlore.dev> <447172.patch.e4dec33e221d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447172#discussion_r2387938710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "humanshell";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "juanparati";
> +    repo = "humanshell";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
