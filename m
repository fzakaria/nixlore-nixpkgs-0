From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: build libLLVM with LTO by default (GCC fat-LTO)
Date: Mon, 24 Aug 2026 14:31:03 +0000
Message-ID: <532479.c5396691933@nixpkgs.nixlore.dev>
In-Reply-To: <532479@nixpkgs.nixlore.dev>
References: <532479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532479#issuecomment-5396691933
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we build rust ourself, and i guess clang is similar, we loose 1-2% speed in the compiler downstram and that will sum up. Rustc is compiled with lto and a few other flags.
I wanted no regression so i startend this.
Keep in mind, every percent compile time opimization in the compiler will add up the CPU weeks downstream. Adding a few mb is worth any time savings in my opinion. 

I will create us a proper benchmark so we will have so hard values when I have some time and tokens left ;)
