From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.4.4 -> 3.5.0
Date: Sun, 16 Aug 2026 15:31:20 +0000
Message-ID: <552582.rc3792106194@nixpkgs.nixlore.dev>
In-Reply-To: <552582@nixpkgs.nixlore.dev>
References: <552582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552582#discussion_r3792106194
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rr/rrsync/package.nix b/pkgs/by-name/rr/rrsync/package.nix
> @@ -17,8 +17,6 @@ stdenv.mkDerivation {
>    dontConfigure = true;
>    dontBuild = true;
>  
> -  inherit (rsync) patches;

I'm against dropping this, I'd rather rsync feature a empty list of patches than risking forgetting to re-add this inherit in the future.
