From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rod: init at 0.1.13
Date: Sat, 29 Nov 2025 10:43:32 +0000
Message-ID: <462856.rc2572948019@nixpkgs.nixlore.dev>
In-Reply-To: <462856.rc2572947392@nixpkgs.nixlore.dev>
References: <462856@nixpkgs.nixlore.dev> <462856.rc2572947392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462856#discussion_r2572948019
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rod/package.nix b/pkgs/by-name/ro/rod/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  name = "rod";
> +  version = "0.1.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "leiserfg";
> +    repo = "rod";
> +    rev = finalAttrs.version;

Good catch, I need to update my nix snippets :sweat_smile:
