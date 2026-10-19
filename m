From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min: drop
Date: Mon, 19 Oct 2026 17:40:12 +0000
Message-ID: <531896.rc4316913727@nixpkgs.nixlore.dev>
In-Reply-To: <531896.patch.f7c8efc098be@nixpkgs.nixlore.dev>
References: <531896@nixpkgs.nixlore.dev> <531896.patch.f7c8efc098be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531896#discussion_r4316913727
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1466,6 +1466,7 @@ mapAliases {
>    migra = throw "migra has been removed because it has transitively been marked as broken since May 2024, and is unmaintained upstream."; # Added 2025-10-11
>    mihomo-party = throw "'mihomo-party' has been removed due to upstream license violation"; # Added 2025-08-20
>    mime-types = throw "'mime-types' has been renamed to/replaced by 'mailcap'"; # Converted to throw 2025-10-27
> +  min = throw "'min' has been removed as it depends on pcre, which is deprecated"; # Added 2026-06-15

This date is awfully far in the past now :)
