From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Rocq documentation
Date: Sun, 25 Jan 2026 20:14:06 +0000
Message-ID: <480647.rc2725883488@nixpkgs.nixlore.dev>
In-Reply-To: <480647.patch.9ad70fb60d06@nixpkgs.nixlore.dev>
References: <480647@nixpkgs.nixlore.dev> <480647.patch.9ad70fb60d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480647#discussion_r2725883488
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
> @@ -41,108 +44,85 @@ The recommended way of defining a derivation for a Coq library, is to use the `c
> [...]
> +        ];
> +        inherit out;
> +      };
> +    in
>      with lib.versions;
>      lib.switch
> -      [ coq.version mathcomp.version ]
> +      [ coq.coq-version mathcomp.version ]

I don't think this `coq` variable is defined, is it?
