From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3, python3-bootstrap: enable strictDeps, enable structuredAttrs
Date: Wed, 12 Aug 2026 20:26:31 +0000
Message-ID: <552009.c5272415091@nixpkgs.nixlore.dev>
In-Reply-To: <552009@nixpkgs.nixlore.dev>
References: <552009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552009#issuecomment-5272415091
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that was only the case for `mkPythonDerivation` and its descendants? This is the cpython interpreter (wasn't sure how to call it in the commit message) and the bootstrap, which use plain `mkDerivation`.

Regardless, I'd love to see `__structuredAttrs` tested on the full Python package set at some point.
