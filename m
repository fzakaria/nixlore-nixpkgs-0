From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 03 Oct 2026 17:33:38 +0000
Message-ID: <569842.rc4174144224@nixpkgs.nixlore.dev>
In-Reply-To: <569842.rc4173542519@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.rc4173542519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4174144224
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

I agree it makes maintenance harder and provides an opportunity for drift. However, given it is a temporary transition period, I'd still bias towards user experience\* rather than eliminating drift.

That said I don't feel strongly, and this is your domain.

\*I.e., keeping at least one manual complete until the transition is done
