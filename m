From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: recordbox
Date: Sun, 12 Jul 2026 14:57:27 +0000
Message-ID: <540999.c4951625391@nixpkgs.nixlore.dev>
In-Reply-To: <540999@nixpkgs.nixlore.dev>
References: <540999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540999#issuecomment-4951625391
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a rustc update (intentionally) caused this. https://github.com/rust-lang/rust/pull/152543
