From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] norgolith: 0.4.0 -> 1.3.1, norgolith-mcp: init at 1.1.0, norgolith-plugin-sdk: init at 1.1.1
Date: Sat, 18 Jul 2026 12:55:58 +0000
Message-ID: <543045.rc3608400672@nixpkgs.nixlore.dev>
In-Reply-To: <543045.patch.71d2424a685f@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev> <543045.patch.71d2424a685f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045#discussion_r3608400672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/norgolith/package.nix b/pkgs/by-name/no/norgolith/package.nix
> @@ -43,9 +44,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    meta = {
>      description = "The monolithic Norg static site generator built with Rust";
>      homepage = "https://norgolith.amartin.beer";
> -    changelog = "https://github.com/NTBBloodbath/norgolith/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/norgolith/core/releases/tag/${finalAttrs.pname}-v${finalAttrs.version}";

same here
