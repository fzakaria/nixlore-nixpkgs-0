From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgestures: drop
Date: Sat, 16 May 2026 15:28:02 +0000
Message-ID: <520972.rc3253012424@nixpkgs.nixlore.dev>
In-Reply-To: <520972.patch.405327bff031@nixpkgs.nixlore.dev>
References: <520972@nixpkgs.nixlore.dev> <520972.patch.405327bff031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520972#discussion_r3253012424
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1103,6 +1103,7 @@ mapAliases {
>    libFS = libfs; # Added 2026-02-04
>    libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
>    libgda = throw "'libgda' has been renamed to/replaced by 'libgda5'"; # Converted to throw 2025-10-27
> +  libgestures = throw "'libgestures' has been removed due to lack of maintenance"; # Converted 2025-05-16

```suggestion
  libgestures = throw "'libgestures' has been removed due to lack of maintenance"; # Converted 2026-05-16
```
I make this mistake too often too...
