From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.2.0 -> 6.2.4, build against OpenSSL instead of mbedtls
Date: Thu, 12 Nov 2026 16:31:02 +0000
Message-ID: <587260.c6829502427@nixpkgs.nixlore.dev>
In-Reply-To: <587260@nixpkgs.nixlore.dev>
References: <587260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587260#issuecomment-6829502427
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and TLS worked. Tested connecting and making a call.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587260 --checkout commit`
Commit: `eafcedd07326d01871ded1c8196438b2f0ea464f`

---
### `x86_64-linux`

  ✅ 14 packages built:

- linphonePackages.bcunit
- linphonePackages.bctoolbox
- linphonePackages.ortp
- trx
- linphonePackages.belr
- linphonePackages.belle-sip
- linphonePackages.lime
- linphonePackages.bzrtp
- linphonePackages.belcard
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- msilbc
- linphonePackages.liblinphone
- linphonePackages.linphone-desktop
