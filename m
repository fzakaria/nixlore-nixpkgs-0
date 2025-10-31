From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Fri, 31 Oct 2025 21:14:04 +0000
Message-ID: <425872.rc2482693168@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2482693168
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/booklore/package.nix b/pkgs/by-name/bo/booklore/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +let
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "adityachandelgit";
> +    repo = "BookLore";
> +    tag = "v${version}";
> +    hash = "sha256-FxvVqaicqOq3h3Oy+tGKc0AnBBabpIRGZ0diniBQrEQ=";

```suggestion
    hash = "sha256-etrlV8NHxsX43FkkRZ0HTKSCBlIbZXAYB+V0qlJPP/c=";
```
