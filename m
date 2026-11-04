From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocksdb: refactor and update to 11.8.1
Date: Wed, 04 Nov 2026 01:44:05 +0000
Message-ID: <576026.rc4462604773@nixpkgs.nixlore.dev>
In-Reply-To: <576026.patch.de8d31a90289@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev> <576026.patch.de8d31a90289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026#discussion_r4462604773
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2394,6 +2394,9 @@ mapAliases {
>    robo = throw "'robo' was removed due to lack of in-tree maintenance"; # Added 2026-10-18
>    rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
>    rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
> +  rocksdb_6_23 = throw "'rocksdb_6_23' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
> +  rocksdb_7_10 = throw "'rocksdb_7_10' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20
> +  rocksdb_8_11 = throw "'rocksdb_8_11' has been removed from nixpkgs. Use 'rocksdb' or another supported version instead."; # Added 2026-10-20

We are currently restricting breaking changes: https://github.com/NixOS/nixpkgs/issues/567567, please keep them for this release.
