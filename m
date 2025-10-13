From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {spandsp,spandsp3}: Enable tests, adopt
Date: Mon, 13 Oct 2025 19:57:57 +0000
Message-ID: <451464.c3398884415@nixpkgs.nixlore.dev>
In-Reply-To: <451464@nixpkgs.nixlore.dev>
References: <451464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451464#issuecomment-3398884415
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin / Clang should be "fixed". https://github.com/freeswitch/spandsp/commit/0446f4e0c72553f3ea9b50c5333ece6ac980e58d is the upstream commit that *prolly* fixes Clang compatibility, but it's p big, so opting to just not bothering with tests unless we're using GCC.
