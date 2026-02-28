From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 14:52:58 +0000
Message-ID: <495221.rc2867539634@nixpkgs.nixlore.dev>
In-Reply-To: <495221.r3870485801@nixpkgs.nixlore.dev>
References: <495221@nixpkgs.nixlore.dev> <495221.r3870485801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495221#discussion_r2867539634
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix b/pkgs/data/themes/colorfuldarkglobal6-kde/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "colorfuldarkglobal6-kde";
> +  version = "20260129";
> +
> +  src = fetchFromGitHub {
> +    owner = "L4ki";
> +    repo = "Colorful-Plasma-Themes";
> +    rev = "main";
> +    sha256 = "bC4uAHnR4xZ50nEmG4Xyr0APvgL2r0BMD6b4a8UJbD0=";

```suggestion
    hash = "sha256-bC4uAHnR4xZ50nEmG4Xyr0APvgL2r0BMD6b4a8UJbD0=";
```
