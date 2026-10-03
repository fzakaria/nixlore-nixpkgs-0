From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 03 Oct 2026 14:31:09 +0000
Message-ID: <569842.rc4173546116@nixpkgs.nixlore.dev>
In-Reply-To: <569842.patch.79564aed3e61@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.patch.79564aed3e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4173546116
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -373,6 +373,11 @@ rec {
>      descriptionClass = "noun";
>    };
>  
> +  /**
> +    A boolean, its values can be `true` or `false`.
> +
> +    All definitions must have the same value, after priorities. An error is thrown in case of a conflict.

Nit: [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line)



(it was copied from the original docs, but now's a great opportunity to fix)
```suggestion
    All definitions must have the same value, after priorities.
    An error is thrown in case of a conflict.
```
