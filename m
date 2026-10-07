From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of libgit2 in Rust crates
Date: Wed, 07 Oct 2026 12:10:38 +0000
Message-ID: <570939.c6037612860@nixpkgs.nixlore.dev>
In-Reply-To: <570939@nixpkgs.nixlore.dev>
References: <570939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570939#issuecomment-6037612860
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-cache` uses a version of `libgit2-sys` that is too old to support forced un-vendoring.
