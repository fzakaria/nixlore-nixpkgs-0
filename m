From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 03 Oct 2026 14:35:49 +0000
Message-ID: <569842.rc4173559424@nixpkgs.nixlore.dev>
In-Reply-To: <569842.patch.79564aed3e61@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.patch.79564aed3e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4173559424
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/function-catalog.json b/doc/function-catalog.json
> @@ -35,9 +35,14 @@
>      {
>        "id": "derivations",
>        "description": "miscellaneous derivation-specific functions"
> +    },
> +    {
> +      "id": "types",
> +      "description": "module system types"

I forget if we have a system for including preamble markdown at the top of the `lib.types` ref-docs? If so, it'd be nice to mirror the "documentation is currently being moved" warning in both manuals. No problem if not.
