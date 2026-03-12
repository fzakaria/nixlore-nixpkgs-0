From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: add rustc-demangle optional dependency
Date: Thu, 12 Mar 2026 12:07:06 +0000
Message-ID: <499085.c4046228298@nixpkgs.nixlore.dev>
In-Reply-To: <499085@nixpkgs.nixlore.dev>
References: <499085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499085#issuecomment-4046228298
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This will add support for demangling of Rust symbols, which is an optional dependency and compiled in if found during build time.
> > The only other optional demangler dependency is d_demangler, which is not packaged in nixpkgs.
> > [...]
> > I still found some pre-v0 symbols which didn't get demangled, will take a look and undraft once ready.
> 
> Should this PR not be superseded by #481593?

Oh right, totally missed that, sorry.
