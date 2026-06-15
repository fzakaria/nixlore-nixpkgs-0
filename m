From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gram: 2.1.2 -> 2.2.0
Date: Mon, 15 Jun 2026 17:48:58 +0000
Message-ID: <531689.c4710713340@nixpkgs.nixlore.dev>
In-Reply-To: <531689@nixpkgs.nixlore.dev>
References: <531689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531689#issuecomment-4710713340
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is something a bump of libgit2 in nixpkgs could fix? I'd prefer not to use the vendored version.

Edit: I see the problem seems to be in this, from the libgit2-sys build.rs:

https://github.com/rust-lang/git2-rs/blob/63b680ba068fa064087358ea5ae319f224822b26/libgit2-sys/build.rs#L15-L25

Still I'd prefer not to use the vendored version if we can help it.
