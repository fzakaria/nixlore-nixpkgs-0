From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: build libLLVM with LTO by default (GCC fat-LTO)
Date: Mon, 24 Aug 2026 10:19:41 +0000
Message-ID: <532479.c5393863139@nixpkgs.nixlore.dev>
In-Reply-To: <532479@nixpkgs.nixlore.dev>
References: <532479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532479#issuecomment-5393863139
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blahai: 'fat LTO' is not to be confused with 'full LTO'. And thinlto is an LLVM concept but this commit is about GCC.

I agree though that thinlto builds are much more managable than full lto builds; but this would also involve switching the compiler of LLVM over to clang, may have another set of considerations.
