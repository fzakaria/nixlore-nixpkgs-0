From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.1.0 -> 6.2.0
Date: Sat, 08 Aug 2026 14:26:27 +0000
Message-ID: <549923.c5226531310@nixpkgs.nixlore.dev>
In-Reply-To: <549923@nixpkgs.nixlore.dev>
References: <549923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549923#issuecomment-5226531310
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took many retries but eventually I did get the source.  However the new version is unable to place calls for me. I get "Error\nCall could not be created." My account also has a red exclamation mark and when I go there I see "Error retrieving devices : Invalid Content-Type in response".

I don't know if this is an issue with my (SIP) provider or something else but it makes the app basically unusable for me. I don't have time to investigate further right now but hopefully can find time this weekend. There is nothing in the logs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549923 --checkout commit`
Commit: `312f0e7ffd4563b23fb468e3da29de0f89b8946b`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- osmo-hnbgw
- tests.config-nix-unit

  :white_check_mark: 23 packages built:

- libosmoabis
- linphonePackages.bc-zxing-cpp
- linphonePackages.bctoolbox
- linphonePackages.bcunit
- linphonePackages.belcard
- linphonePackages.belle-sip
- linphonePackages.belr
- linphonePackages.bzrtp
- linphonePackages.liblinphone
- linphonePackages.lime
- linphonePackages.linphone-desktop
- linphonePackages.mediastreamer2
- linphonePackages.msopenh264
- linphonePackages.ortp
- msilbc
- osmo-bsc
- osmo-bts
- osmo-hlr
- osmo-hnodeb
- osmo-mgw
- osmo-msc
- osmo-sgsn
- trx
