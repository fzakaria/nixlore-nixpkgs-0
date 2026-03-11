From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: intel-oneapi.base
Date: Wed, 11 Mar 2026 04:31:47 +0000
Message-ID: <498190.c4036284716@nixpkgs.nixlore.dev>
In-Reply-To: <498190@nixpkgs.nixlore.dev>
References: <498190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498190#issuecomment-4036284716
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT it got broken by this treewide commit: https://github.com/NixOS/nixpkgs/commit/520e2f27a560e720ed6e12e13d93f3711fffba4a#diff-9825ea8d3a31c90ca595b7034edcde8bd02ac04b76a465274de7d56488fae327

The `mesa` dep got dropped, which was providing `libgbm`

Opened a PR to add (just) `libgbm` back to the deps in #498719
