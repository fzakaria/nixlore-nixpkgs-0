From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libp11: set p11-kit proxy as default PKCS#11 module
Date: Wed, 19 Aug 2026 22:11:12 +0000
Message-ID: <550646.c5348619391@nixpkgs.nixlore.dev>
In-Reply-To: <550646@nixpkgs.nixlore.dev>
References: <550646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550646#issuecomment-5348619391
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit this PR is probably close to you: it makes libp11's engine default to the p11-kit proxy, so p11-kit-registered modules (tpm2-pkcs11 among them, see #550647) work through the OpenSSL engine without per-consumer module paths.
Would you be able to review/merge? Part of a small series with #550647 and #550650 (wpa_supplicant EAP-TLS via TPM).
