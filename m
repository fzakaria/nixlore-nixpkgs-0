From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (H-J)
Date: Sun, 15 Feb 2026 19:37:20 +0000
Message-ID: <490081.rc2809866793@nixpkgs.nixlore.dev>
In-Reply-To: <490081.rc2807960070@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev> <490081.rc2807960070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081#discussion_r2809866793
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
> @@ -48,7 +48,7 @@ buildGoModule rec {
>  
>    # Required to workaround test error:
>    #   panic: mkdir /homeless-shelter: permission denied
> -  HOME = "$TMPDIR";
> +  env.HOME = "$TMPDIR";

Done.
