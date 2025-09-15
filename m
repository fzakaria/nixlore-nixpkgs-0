From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-knots: 28.1.knots20250305 -> 29.1.knots20250903
Date: Mon, 15 Sep 2025 17:46:30 +0000
Message-ID: <443212.c3293284751@nixpkgs.nixlore.dev>
In-Reply-To: <443212@nixpkgs.nixlore.dev>
References: <443212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443212#issuecomment-3293284751
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at `pkgs/applications/blockchains/bitcoin-knots/default.nix` and make the changes in a way they are minimal.

So for example use `(lib.cmakeBool "BUILD_GUI" true)` instead of `"-DBUILD_GUI=ON"` etc.
