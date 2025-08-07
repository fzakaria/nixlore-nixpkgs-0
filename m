From: "ryanabrams" <ryanabrams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mise: mise install fails on darwin
Date: Thu, 07 Aug 2025 15:08:16 +0000
Message-ID: <427748.c3164596493@nixpkgs.nixlore.dev>
In-Reply-To: <427748@nixpkgs.nixlore.dev>
References: <427748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427748#issuecomment-3164596493
X-GitHub-Login: ryanabrams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this as well, and I believe it may be related to this RustLang issue: [Rust 1.88.0 causes broken HTTP requests with hyper on x86_64-darwin on optimization levels greater than 1](https://github.com/rust-lang/rust/issues/144163)

That report appears to say that the fix has been backported to Rust 1.89, which was officially released today, though I don't know how long it will take for that fix to make it's way through the chain to this package.
