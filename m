From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] youtube-dl: drop
Date: Sat, 14 Nov 2026 10:08:15 +0000
Message-ID: <588018.rc4572959378@nixpkgs.nixlore.dev>
In-Reply-To: <588018.patch.79036fd49b82@nixpkgs.nixlore.dev>
References: <588018@nixpkgs.nixlore.dev> <588018.patch.79036fd49b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588018#discussion_r4572959378
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1458,7 +1458,7 @@ builtins.intersectAttrs super {
>      let
>        path = pkgs.lib.makeBinPath [
>          pkgs.ffmpeg
> -        pkgs.youtube-dl
> +        pkgs.yt-dlp

cut-the-crap hardcodes the youtube-dl binary, so it will no longer work with this change.
