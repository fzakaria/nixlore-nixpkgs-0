From: "hakujin" <hakujin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shen-scheme: init at 0.50
Date: Mon, 26 Oct 2026 03:06:50 +0000
Message-ID: <570324.c6407310493@nixpkgs.nixlore.dev>
In-Reply-To: <570324@nixpkgs.nixlore.dev>
References: <570324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570324#issuecomment-6407310493
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible for us to build
> 
> > the pre-generated .scm files and shen-scheme-runtime.ss.
> 
> ourselves? It would be nice not to rely upon upstream for generation.

Yeah, but it's a bit messy because we need to bootstrap a (different) copy of `shen-scheme` to generate the computed intermediate source assets. I don't think this buys us anything versus using the pre-generated copies.
