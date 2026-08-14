From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: remove xhtml1
Date: Fri, 14 Aug 2026 01:54:02 +0000
Message-ID: <545189.c5288508739@nixpkgs.nixlore.dev>
In-Reply-To: <545189@nixpkgs.nixlore.dev>
References: <545189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545189#issuecomment-5288508739
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a library, though, so it doesn't need updates. It's a standard, so if the standard hasn't changed, it doesn't need updates. The standard itself hasn't changed, although XHTML-1.0 was superseded by XHTML-1.1 and then by XHTML+RDFa 1.1 (from 2015). So `xhtml1` could have been replaced by one of those instead of being removed.

All of that has now been subsumed by XHTML5, which is a serialization variation of HTML5. It looks like the best replacement for my `xmllint --valid` workflow is the official HTML5 validator (`validator-nu`, which is in nixpkgs) with an `--xml` option, so I'll give that a try.
