From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdisplay-info: 0.2.0 -> 0.3.0; libdisplay-info_0_2: init
Date: Sat, 30 Aug 2025 14:05:10 +0000
Message-ID: <433259.c3239288278@nixpkgs.nixlore.dev>
In-Reply-To: <433259@nixpkgs.nixlore.dev>
References: <433259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433259#issuecomment-3239288278
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I won't be able to review this, but the fact that it broke Rust-based WMs needs attention.

- https://github.com/Smithay/libdisplay-info-rs/issues/15

See also, e.g. niri release notes today: https://github.com/YaLTeR/niri/releases/tag/v25.08

> Niri still requires libdisplay-info 0.2 (not 0.3). When libdisplay-info-rs updates its requirement, you will likely be able to bump it in niri with no other changes.

So, either we wait to merge this, or make a new PR that keeps 0.2 around until it is no longer necessary.
