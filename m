From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sign-nostr: init at 0.1.0-unstable-2026-10-03
Date: Sat, 03 Oct 2026 01:07:02 +0000
Message-ID: <569176.c5963938029@nixpkgs.nixlore.dev>
In-Reply-To: <569176@nixpkgs.nixlore.dev>
References: <569176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569176#issuecomment-5963938029
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 🧪 Runtime Verification
Tested on `x86_64-linux` (NixOS):
- Verified BIP-340 Schnorr signature generation (`git-sign-nostr -bsau <pubkey>`) and verification (`git-sign-nostr --verify <sig> -`).
- Confirmed full GnuPG compatibility emulation (`[GNUPG:] GOODSIG` / `VALIDSIG`) for git commit and tag signing.
