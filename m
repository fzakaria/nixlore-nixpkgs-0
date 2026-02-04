From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: fex
Date: Wed, 04 Feb 2026 12:44:24 +0000
Message-ID: <486904.c3847235419@nixpkgs.nixlore.dev>
In-Reply-To: <486904@nixpkgs.nixlore.dev>
References: <486904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486904#issuecomment-3847235419
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, scratch that (kind of), it's not reproducible but not for the reason i thought. fex-emu's jemalloc uses a predefined LG_PAGE of 12, so only 4K. it can be changed but requires patching their jemalloc's pregen headers, there's no cmake variable for it
