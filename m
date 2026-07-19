From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-warp: 2026.3.846.0 -> 2026.6.836.0 (Darwin: 2026.6.822.0)
Date: Sun, 19 Jul 2026 08:41:55 +0000
Message-ID: <542553.rc3610213560@nixpkgs.nixlore.dev>
In-Reply-To: <542553.rc3608967955@nixpkgs.nixlore.dev>
References: <542553@nixpkgs.nixlore.dev> <542553.rc3608967955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542553#discussion_r3610213560
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
> @@ -135,44 +206,108 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ''}
>    '';
> 
>    doInstallCheck = stdenv.hostPlatform.isLinux;
> 
> -  # The Sparkle.framework in the upstream macOS package contains a broken symlink
> -  # (XPCServices -> Versions/Current/XPCServices) where the target doesn't exist.
> -  # This is present in the official installed app and doesn't affect functionality.

Re-added the comment. The note is 6 months old and dontCheckForBrokenSymlinks remains active. I think the bug status needs to be double-checked with macOS
