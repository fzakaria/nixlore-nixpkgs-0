From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: do not install .bat files, even on WSL
Date: Mon, 08 Dec 2025 22:34:58 +0000
Message-ID: <468779.c3629297507@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779#issuecomment-3629297507
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to be clear on the motivation for this change, this doesn't have to do with composer updates. This has to do with two hash-identical copies of *the same composer version*, one running on normal Linux and one on WSL, producing different output in `vendor/bin`, because WSL generates `.bat` files in addition to Linux executables (so the vendor directory can be used on the Windows host OS).
