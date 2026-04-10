From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timr-tui: 1.6.1 -> 1.8.0
Date: Fri, 10 Apr 2026 15:08:05 +0000
Message-ID: <508611.rc3065106452@nixpkgs.nixlore.dev>
In-Reply-To: <508611.patch.df175d75df30@nixpkgs.nixlore.dev>
References: <508611@nixpkgs.nixlore.dev> <508611.patch.df175d75df30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508611#discussion_r3065106452
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timr-tui/package.nix b/pkgs/by-name/ti/timr-tui/package.nix
> @@ -60,7 +60,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      changelog = "https://github.com/sectore/timr-tui/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
>      mainProgram = "timr-tui";
> -    maintainers = [ lib.maintainers.flokkq ];
> +    maintainers = with lib.maintainers; [
> +      flokkq
> +      sectore

1. better separate the update from adopting the package
2. the maintainer entry commit must precede the adoption one
