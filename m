From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Thu, 27 Aug 2026 03:13:52 +0000
Message-ID: <550650.c5433893973@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5433893973
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any way we can do a NixOS test for this? It looks like it should work but it would be neat to see the end to end test using swtpm, hostapd, and vwifi (check the kismet tests for a good example of simulating wifi in VM tests, including hostapd and a station).

Honestly, looks like a fun exercise regardless, you've hit the intersection of poking at wifi, TPM2, PKCS#11, and simulating weird hardware in tests, and this is why I added vwifi in the first place.
