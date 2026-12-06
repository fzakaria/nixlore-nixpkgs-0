From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saa: init at 1.5.0; ipmicfg: deprecate in favor of saa
Date: Sun, 06 Dec 2026 17:05:09 +0000
Message-ID: <510096.rc4817829922@nixpkgs.nixlore.dev>
In-Reply-To: <510096.patch.9eb0fbe02261@nixpkgs.nixlore.dev>
References: <510096@nixpkgs.nixlore.dev> <510096.patch.9eb0fbe02261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510096#discussion_r4817829922
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -947,6 +947,7 @@ mapAliases {
>    ipfs-migrator = throw "'ipfs-migrator' has been renamed to/replaced by 'kubo-migrator'"; # Converted to throw 2025-10-27
>    ipfs-migrator-all-fs-repo-migrations = throw "'ipfs-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
>    ipfs-migrator-unwrapped = throw "'ipfs-migrator-unwrapped' has been renamed to/replaced by 'kubo-migrator-unwrapped'"; # Converted to throw 2025-10-27
> +  ipmicfg = warnAlias "'ipmicfg' has been renamed to/replaced by 'saa'" saa; # Added 2026-04-15

is saa a drop-in replacement, or should this instead be a `throw`?
