From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] rke2: update all packages
Date: Wed, 18 Nov 2026 21:03:42 +0000
Message-ID: <589851.c6991574713@nixpkgs.nixlore.dev>
In-Reply-To: <589851@nixpkgs.nixlore.dev>
References: <589851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589851#issuecomment-6991574713
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I had the vendor derivation already in the store from testing https://github.com/NixOS/nixpkgs/pull/588988, so the tests just picked it up and didn't actually check the hash. Fixed output derivations are tricky

Anyway, looks good now. Thanks
