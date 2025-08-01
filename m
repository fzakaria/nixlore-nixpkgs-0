From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use `-fmacro-prefix-map` to scrub `__FILE__` references
Date: Fri, 01 Aug 2025 13:30:48 +0000
Message-ID: <429880.r3079262619@nixpkgs.nixlore.dev>
In-Reply-To: <429880@nixpkgs.nixlore.dev>
References: <429880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429880#pullrequestreview-3079262619
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked that this PR restores unmangled paths in debug symbols in pkgLLVM, clangStdenv and stdenv on linux, and that I can run gdb through a template instantiation. You are probably right that the mangling in probably unnecessary for debug symbols since https://github.com/NixOS/nixpkgs/commit/be41f86a80f9d6e5910ce153057560cb672a2b83, I had forgotten about this.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
