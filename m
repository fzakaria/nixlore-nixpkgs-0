From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: fix GMP_jll and stdlib pkgimages on Darwin
Date: Fri, 13 Nov 2026 01:01:01 +0000
Message-ID: <583108.c6840599749@nixpkgs.nixlore.dev>
In-Reply-To: <583108@nixpkgs.nixlore.dev>
References: <583108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583108#issuecomment-6840599749
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we send deps/gmp.mk fix upstream?

Hmm yeah I would think upstream might want it. I'll look into that.

In the meantime I think we should probably merge this, since it brings good fixes to Julia on Darwin.
