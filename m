From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Mon, 13 Jul 2026 02:01:16 +0000
Message-ID: <540913.c4953769768@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-4953769768
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Root cause: fix the SDK-26.5 static-link regression for the Lua C bindings.
> 
> I'm not convinced just adding flags to the `pandoc-cli` package will ensure the features are enabled, especially if there's an underlying linking issue.
> 
> Have you tried (locally) rebasing this PR on master or nixpkgs-unstable,[1](#user-content-fn-1-79af5c99b63d2bfc06f057add3c78ef6) and then building/running the pandoc executables?
> 
> ## Footnotes
> 1. so that you don't need to rebuild things like `stdenv` [↩](#user-content-fnref-1-79af5c99b63d2bfc06f057add3c78ef6)

Yeah, to be honest I'm completely out of my element here. I can say that when I tried to build `starship` against latest nixpkgs-unstable, it failed with a linker error -- so it could definitely be, like, a broader problem that this fix is to narrow to address.
