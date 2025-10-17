From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioesphomeapi: 41.13.0 -> 42.0.0
Date: Fri, 17 Oct 2025 03:05:35 +0000
Message-ID: <452747.r3347860780@nixpkgs.nixlore.dev>
In-Reply-To: <452747@nixpkgs.nixlore.dev>
References: <452747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452747#pullrequestreview-3347860780
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Need to disable `tests/test_host_resolver.py` on Darwin due to lack of network namespacing. (Python 3.12 and 3.13 builds collide and one of them fails.)
