From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 16:20:04 +0000
Message-ID: <578828.rc4371495013@nixpkgs.nixlore.dev>
In-Reply-To: <578828.patch.a2a954f3a378@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.patch.a2a954f3a378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4371495013
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fuse.nix b/nixos/modules/programs/fuse.nix
> @@ -50,7 +49,6 @@ in
>          };
>        in
>        {
> -        fusermount = mkSetuidRoot "${lib.getBin pkgs.fuse}/bin/fusermount";
>          fusermount3 = mkSetuidRoot "${lib.getBin pkgs.fuse3}/bin/fusermount3";

you can inline the `mkSetuidRoot` helper now
