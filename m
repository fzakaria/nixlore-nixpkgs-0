From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Thu, 27 Aug 2026 07:00:24 +0000
Message-ID: <550650.c5435494865@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5435494865
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right, you can do a single node test with both supplicant and hostapd, and they can share the same ieee80211 hwsim interface. vwifi is meant for doing things like monitor mode, 802.11s, and other esoteric things that can't be simulated on a single vm.
