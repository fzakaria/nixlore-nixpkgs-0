From: "sectore" <sectore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timr-tui: 1.6.1 -> 1.8.0
Date: Fri, 10 Apr 2026 15:48:46 +0000
Message-ID: <508611.rc3065316904@nixpkgs.nixlore.dev>
In-Reply-To: <508611.rc3065106452@nixpkgs.nixlore.dev>
References: <508611@nixpkgs.nixlore.dev> <508611.rc3065106452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508611#discussion_r3065316904
X-GitHub-Login: sectore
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

@acid-bong Do you want to have those two commits extracted into another TWO different PRs?
