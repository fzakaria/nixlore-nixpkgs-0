From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 3.11.0 -> 3.12.0
Date: Sun, 08 Nov 2026 06:54:16 +0000
Message-ID: <582712.c6718451165@nixpkgs.nixlore.dev>
In-Reply-To: <582712@nixpkgs.nixlore.dev>
References: <582712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582712#issuecomment-6718451165
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it worked before, it seems linked to this: https://github.com/NixOS/nixpkgs/pull/581018#pullrequestreview-5717705340
Updating `wealthfolio-server` required the following: `aws-lc`, `sqlcipher`, `zstd`, as indicated in https://github.com/NixOS/nixpkgs/pull/583305, so that might be the packages needed for `wealthfolio` too.
