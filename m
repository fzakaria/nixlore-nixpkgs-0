From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ida-free on OpenSUSE 15.5
Date: Mon, 28 Jul 2025 10:34:11 +0000
Message-ID: <428958.c3126603356@nixpkgs.nixlore.dev>
In-Reply-To: <428958@nixpkgs.nixlore.dev>
References: <428958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428958#issuecomment-3126603356
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. It's the `stdenv` package, but unless you do any funky stuff, it should be `ld` as distributed with GCC by default.

I agree that it's strange that I can't reproduce this. There might be impurities like the ldcache, which might come into play here.
