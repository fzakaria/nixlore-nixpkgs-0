From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] presenterm: 0.16.0 -> 0.16.1
Date: Sun, 22 Feb 2026 10:17:23 +0000
Message-ID: <492704.rc2837524690@nixpkgs.nixlore.dev>
In-Reply-To: <492704.patch.340154e3daee@nixpkgs.nixlore.dev>
References: <492704@nixpkgs.nixlore.dev> <492704.patch.340154e3daee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492704#discussion_r2837524690
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -66,7 +66,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      changelog = "https://github.com/mfontanini/presenterm/releases/tag/v${finalAttrs.version}";
>      homepage = "https://github.com/mfontanini/presenterm";
>      license = lib.licenses.bsd2;
> -    maintainers = with lib.maintainers; [ mikaelfangel ];
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage

this change will require approval from maintainer, upto you to split into separate PRs
