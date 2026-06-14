From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frzscr: init at 1.1.0
Date: Sun, 14 Jun 2026 10:46:07 +0000
Message-ID: <531610.rc3409408771@nixpkgs.nixlore.dev>
In-Reply-To: <531610.patch.c9e5058f8d02@nixpkgs.nixlore.dev>
References: <531610@nixpkgs.nixlore.dev> <531610.patch.c9e5058f8d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531610#discussion_r3409408771
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frzscr/package.nix b/pkgs/by-name/fr/frzscr/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "frzscr";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "heather7283";
> +    repo = "frzscr";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
