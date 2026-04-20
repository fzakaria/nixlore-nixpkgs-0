From: "0xb10c" <b10c@b10c.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin: 30.2 -> 31.0
Date: Mon, 20 Apr 2026 14:38:41 +0000
Message-ID: <511756.patch.349f59217268@nixpkgs.nixlore.dev>
In-Reply-To: <511756@nixpkgs.nixlore.dev>
References: <511756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511756/commits/349f5921726859b54622cfddbdb0bcf8e2ade258
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bitcoincore.org/en/releases/31.0/

This as libsodium as a buildInput. Without it, bitcoind fails to start
with:

error while loading shared libraries: libsodium.so.26: cannot open shared object file: No such file or directory
---
[nixlore: this commit changes 52178 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/349f5921726859b54622cfddbdb0bcf8e2ade258.patch
