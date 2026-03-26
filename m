From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Thu, 26 Mar 2026 08:54:19 +0000
Message-ID: <501660.c4132792919@nixpkgs.nixlore.dev>
In-Reply-To: <501660@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#issuecomment-4132792919
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I actually don’t think this is the worst behavior… it’s just `nix-shell` without all outputs that doesn’t ”work as expected”, but if the docs say that `bin` should be the default for this reasons since one-off ephemeral shells are supposed to be fast/light then thrown away. If you want the full experience, you install it properly (or use `nix shell`). I’m just surprised the behavior is a bit different between `nix-shell` vs. `nix shell` in these regards… This also means if you truly _do_ want the leanest output, you still have `nixtamal.bin` & not get the rest installed.
