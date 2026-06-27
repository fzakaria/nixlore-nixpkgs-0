From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 16:54:35 +0000
Message-ID: <532842.c4819376465@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4819376465
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I plan to create a separate PR for it soon after this is merged (it ideally needs the liblore.so library tho, can use the bundled one in worst case)

FYI I did add a `lib` output here (and stuff the liblore.so from the lore crate in it). So in theory it should be possible to depend on `lore.lib` from this PR at least.
