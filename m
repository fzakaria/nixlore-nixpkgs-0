From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: use sys `aws-lc` and `rust-jemalloc-sys`
Date: Fri, 13 Nov 2026 19:52:45 +0000
Message-ID: <587371.c6863305766@nixpkgs.nixlore.dev>
In-Reply-To: <587371@nixpkgs.nixlore.dev>
References: <587371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587371#issuecomment-6863305766
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Later versions of stalwart uses `tikv-jemallocator = { version = "0.7", features = ["unprefixed_malloc_on_supported_platforms"] }`, thus unprefixed, 0.16 maybe still using the prefixed version.
> 
> this does seem to fix build issue, thanks.

Please test on a live instance with rocksdb though, there was some compatibility issue with prefixed jemalloc and rocksdb causing crash.
