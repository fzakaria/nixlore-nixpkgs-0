From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 16:19:13 +0000
Message-ID: <532842.c4819061969@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4819061969
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried splitting the derivation, but the client-only build still seemed to build almost everything still, so it seems like a wash to me. I didn't scientifically test it, but it definitely sat there for several minutes and compiled crates like `lore-aws`, even though I pretty much just copied your technique for splitting the build.

I also can't get tests to work. For me, it is failing at `tests::sync_entry_point_returns_zero_on_success`.
