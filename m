From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: set pname instead of name
Date: Wed, 04 Feb 2026 01:32:41 +0000
Message-ID: <484539.c3844730254@nixpkgs.nixlore.dev>
In-Reply-To: <484539@nixpkgs.nixlore.dev>
References: <484539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484539#issuecomment-3844730254
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Yeah we can keep `name` that should work, my assumption was that the `ocaml${ocaml.version}` was already added at package set level thats why i removed it, but i seem to have made an incorrect assumption.
> > 
> > It's added at the `ocamlPackages.build*Package` level.
> 
> This package does not make use of any special builder; it's using `stdenv.mkDerivation`.

Yes, which is why `name` must be set here.
