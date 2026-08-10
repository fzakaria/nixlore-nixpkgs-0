From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Mon, 10 Aug 2026 13:57:45 +0000
Message-ID: <551143.rc3750153141@nixpkgs.nixlore.dev>
In-Reply-To: <551143.patch.51864f2ab9b3@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev> <551143.patch.51864f2ab9b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#discussion_r3750153141
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -493,7 +493,7 @@ When using native compilation, `stdenv` is lenient towards incorrect placement o
>  
>  While convenient for getting to a package quickly, this behavior can break cross-compilation. Adding `strictDeps = true` as a parameter to `mkDerivation` or any of its language specific wrappers disables this behavior.
>  
> -The specialized `build*` functions for dlang, emacs, go, nim, ocaml, python, and rust enable this option by default.
> +The specialized `build*` functions for dlang, emacs, go, nim, ocaml, python, and rust, and `tcl.mkTclDerivation` enable this option by default.

```suggestion
The specialized `build*` functions for dlang, emacs, go, nim, ocaml, python, rust, and `tcl.mkTclDerivation` enable this option by default.
```
