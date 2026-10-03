From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 03 Oct 2026 14:30:01 +0000
Message-ID: <569842.rc4173542519@nixpkgs.nixlore.dev>
In-Reply-To: <569842.r5401233176@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.r5401233176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4173542519
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -12,8 +16,7 @@ merging is handled.
>  
>  `types.bool`
>  
> -:   A boolean, its values can be `true` or `false`.
> -    All definitions must have the same value, after priorities. An error is thrown in case of a conflict.

I wonder if we should keep the existing docs in place until everything in the `types` section has been moved?

Pro: users still have a section with complete documentation, instead of bouncing back and forth. \
Con: it is harder to keep track of what has already been moved.
