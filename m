From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 10 Oct 2026 11:17:39 +0000
Message-ID: <569842.rc4237436174@nixpkgs.nixlore.dev>
In-Reply-To: <569842.rc4173542519@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.rc4173542519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4237436174
X-GitHub-Login: hsjobeki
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

How about we keep the types in place in this PR. I'll make one PR to move them all? 
1. PR introduce infra for rendering (this one)
2. PR to move the types.
