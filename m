From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Wed, 29 Jul 2026 16:41:22 +0000
Message-ID: <539283.c5120788185@nixpkgs.nixlore.dev>
In-Reply-To: <539283@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#issuecomment-5120788185
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to have a `passthru.tests` test that verifies this packages raison d'être end-to-end.

Lastly, does `$out/lib/pkgconfig/mkl-dynamic-lp64-gomp.pc` of vanilla MKL not satisfy this use-case already?
