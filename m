From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zef: fix missing rakudo path in wrapper
Date: Sun, 28 Dec 2025 11:19:47 +0000
Message-ID: <474773.r3614639090@nixpkgs.nixlore.dev>
In-Reply-To: <474773@nixpkgs.nixlore.dev>
References: <474773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474773#pullrequestreview-3614639090
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that `zef --version` now works on x86_64-linux and aarch64-darwin.

Before they fail with `/bin/.zef-wrapped: line 32: exec: rakudo: not found`.
