From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of libgit2 in Rust crates
Date: Wed, 07 Oct 2026 08:06:54 +0000
Message-ID: <570939.c6033734184@nixpkgs.nixlore.dev>
In-Reply-To: <570939@nixpkgs.nixlore.dev>
References: <570939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570939#issuecomment-6033734184
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `krankerl` false positive

I just had a look at it myself, it vendors libgit2, but the crate version is too old to support forced vendoring.
https://github.com/rust-lang/git2-rs/commit/59a81cac9ada22b5ea6ca2841f5bd1229f1dd659
