From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.pkgsStatic.pkgsLLVM.hello` != `pkgs.pkgsLLVM.pkgsStatic.hello`
Date: Mon, 18 Aug 2025 16:43:37 +0000
Message-ID: <434755.c3197674211@nixpkgs.nixlore.dev>
In-Reply-To: <434755@nixpkgs.nixlore.dev>
References: <434755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434755#issuecomment-3197674211
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I’d still personally lean towards just banning them nesting and having “variant selection” be something outside of the actual package set. You can construct a static LLVM package set by specifying that in the system at package set instantiation time, and that has clear semantics.)

I am leaning towards that lately as well, but only when considering https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3157823474 - aka providing non-pkgsStatic ways of statically linking stuff. Without `pkgsStatic`, I think all the composition needs vanish quickly.
