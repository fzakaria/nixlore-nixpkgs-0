From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Mon, 20 Jul 2026 07:58:55 +0000
Message-ID: <509836.c5019998664@nixpkgs.nixlore.dev>
In-Reply-To: <509836@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#issuecomment-5019998664
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems that upstream hdf5 is not capable of using a static build of libaec and this is not directly Nixpkgs fault.
> 
> Should we turn off `szipSupport` for static build for now?

We could, but I think that users of `pkgsStatic.hdf5` should make the effort to open this PR and verify it works.
