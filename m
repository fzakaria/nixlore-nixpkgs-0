From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 23:35:33 +0000
Message-ID: <578828.rc4372943331@nixpkgs.nixlore.dev>
In-Reply-To: <578828.patch.7323444b4548@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.patch.7323444b4548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4372943331
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -983,6 +983,7 @@ mapAliases {
>    frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
>    frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
>    fscrypt-experimental = warnAlias "'fscrypt-experimental' has been renamed to/replaced by 'fscrypt'" fscrypt; # Added 2026-01-19
> +  fuse = throw "'fuse' was an alias for `fuse2`, which has been removed. Migrate to `fuse3` instead."; # Added 2026-10-26

You should also drop `fuse` from every package, its fine because they already broken
