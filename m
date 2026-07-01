From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 19:38:44 +0000
Message-ID: <537429.rc3508605860@nixpkgs.nixlore.dev>
In-Reply-To: <537429.rc3507745161@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.rc3507745161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3508605860
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -601,7 +601,7 @@ rec {
>          execFormat = elf;
>          families = { };
>        };
> -      wasi = {
> +      wasip1 = {
>          execFormat = wasm;
>          families = { };
>        };

What're the criteria for considering something a 'family'? I would actually be quite suspicious of non-trivial things claiming to not care about p1 vs p2; they really are very different. (p2 and p3 have a lot of commonality, but that's looking further ahead than this PR.)
