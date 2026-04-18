From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.bitcoinrpc: fix build, modernize
Date: Sat, 18 Apr 2026 22:32:41 +0000
Message-ID: <511017.r4135184747@nixpkgs.nixlore.dev>
In-Reply-To: <511017@nixpkgs.nixlore.dev>
References: <511017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511017#pullrequestreview-4135184747
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds
- Verified that upstream [also uses pytest-asyncio](https://github.com/bibajz/bitcoin-python-async-rpc/blob/3ce0277f166751192481dbe5602fd82ab7bc2022/tox.ini#L11)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
