From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: use sys `aws-lc` and `rust-jemalloc-sys`
Date: Fri, 13 Nov 2026 20:42:07 +0000
Message-ID: <587371.c6864422207@nixpkgs.nixlore.dev>
In-Reply-To: <587371@nixpkgs.nixlore.dev>
References: <587371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587371#issuecomment-6864422207
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I again asked GPT-6.1 Sol to test this, rust-jemalloc-sys does crash with rocksdb, the fix would be 1. use rust-jemalloc-sys-unprefixed, 2. AND Add "tikv-jemallocator/unprefixed_malloc_on_supported_platforms" to buildFeatures.
