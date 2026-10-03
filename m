From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 03 Oct 2026 15:40:00 +0000
Message-ID: <569842.rc4173767044@nixpkgs.nixlore.dev>
In-Reply-To: <569842.rc4173559424@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.rc4173559424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4173767044
X-GitHub-Login: hsjobeki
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

A right we need the same note pointing into the other direction. sadly i think we cannot deduplicate the migration notes.
