From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 23:47:44 +0000
Message-ID: <578828.rc4372981261@nixpkgs.nixlore.dev>
In-Reply-To: <578828.rc4372376986@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.rc4372376986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4372981261
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nak/package.nix b/pkgs/by-name/na/nak/package.nix
> @@ -44,6 +44,7 @@ buildGoModule (finalAttrs: {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> +    broken = true; # stuck on fuse2 via github.com/winfsp/cgofuse/fuse

[a32a822](https://github.com/NixOS/nixpkgs/pull/578828/commits/a32a822914a107d3fd4da00148cccca679b02d1b)
