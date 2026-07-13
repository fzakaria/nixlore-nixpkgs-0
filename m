From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: 0.23.0 -> 0.24.0
Date: Mon, 13 Jul 2026 12:16:28 +0000
Message-ID: <540087.r4684597377@nixpkgs.nixlore.dev>
In-Reply-To: <540087@nixpkgs.nixlore.dev>
References: <540087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540087#pullrequestreview-4684597377
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Linking issue is related to https://github.com/NixOS/nixpkgs/pull/536365 - consider adding `lld` to `nativeBuildInputs` and setting `env.NIX_CFLAGS_LINK = "-fuse-ld=lld";`, and also mentioning your PR in https://github.com/NixOS/nixpkgs/pull/536365 so it can be reverted when it's time.
