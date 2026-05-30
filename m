From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sat, 30 May 2026 02:28:10 +0000
Message-ID: <498040.c4581352162@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4581352162
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[0.22.0](https://github.com/vllm-project/vllm/releases/tag/v0.22.0) has released.

Note that this release has a new dependency `tokenspeed-mla` which doesn't seem to be fully open source:
- https://github.com/lightseekorg/tokenspeed/issues/301
- https://github.com/lightseekorg/tokenspeed/issues/302

This also impacts SGLang which also depends on this package: https://github.com/NixOS/nixpkgs/pull/525141

I have `tokenspeed-mla` packaged without "AOT binaries" but it depends on `tokenspeed-triton` which also isn't open source.

EDIT: They are now packaged in https://github.com/NixOS/nixpkgs/pull/527879.
