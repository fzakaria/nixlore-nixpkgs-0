From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Rocq documentation
Date: Mon, 26 Jan 2026 08:54:10 +0000
Message-ID: <480647.rc2726786907@nixpkgs.nixlore.dev>
In-Reply-To: <480647.patch.9ad70fb60d06@nixpkgs.nixlore.dev>
References: <480647@nixpkgs.nixlore.dev> <480647.patch.9ad70fb60d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480647#discussion_r2726786907
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rocq.section.md b/doc/languages-frameworks/rocq.section.md
> @@ -1,14 +1,17 @@
> -# Coq and coq packages {#sec-language-coq}
> +# Rocq and rocq packages {#sec-language-rocq}
>  
> -## Coq derivation: `coq` {#coq-derivation-coq}
> +Note that "The Rocq Prover" (Rocq for short) is the new name of the
> +proof assistant formerly known as Coq. The `coq` and `coqPackages`
> +derivations currently remain for older versions of Coq and for
> +compatibility during the naming transition period.

Here is a proposal (can be reworked as much as you want):

```suggestion
proof assistant formerly known as Coq. The `coq` and `coqPackages`
derivations currently remain for both older versions of Coq, but also
some versions of Rocq during the renaming transition. In the latter
case, the `coq` derivation encompasses the compatibility binaries
(`coqtop`, `coqc`, etc.) in addition to the `rocq` binary. The packages
in `coqPackages` are the ones which currently still depend on these
compatibility binaries.
```
