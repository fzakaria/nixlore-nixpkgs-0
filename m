From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrsync: unstable-2025-01-27 -> 0.5.0-unstable-2026-05-31, modernize
Date: Sat, 20 Jun 2026 15:20:54 +0000
Message-ID: <530801.rc3446800191@nixpkgs.nixlore.dev>
In-Reply-To: <530801.patch.561f7bb9c927@nixpkgs.nixlore.dev>
References: <530801@nixpkgs.nixlore.dev> <530801.patch.561f7bb9c927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530801#discussion_r3446800191
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrsync/package.nix b/pkgs/by-name/op/openrsync/package.nix
> @@ -18,6 +19,13 @@ stdenv.mkDerivation {
>    # Uses oconfigure
>    prefixKey = "PREFIX=";
>  
> +  passthru.updateScript = nix-update-script {

since the project hasn't had a release for a while, should we use the unstable updater instead?
