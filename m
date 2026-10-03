From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 03 Oct 2026 15:43:03 +0000
Message-ID: <569842.rc4173776147@nixpkgs.nixlore.dev>
In-Reply-To: <569842.rc4173542519@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.rc4173542519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4173776147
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

I'd prefer to keep the docs in one place to not risk drift that comes with reconciling work later.
Once this PR is merged we should be able to move the rest very soon. So hopefully this state shouldn't last long. If progress becomes stale we can add the docs back in case.
