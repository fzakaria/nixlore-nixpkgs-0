From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Mon, 17 Aug 2026 07:43:39 +0000
Message-ID: <550650.c5313242817@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5313242817
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it cannot find the engine: it loads it through OpenSSL's dynamic engine mechanism, which searches only OpenSSL's own store path, and the pkcs11 engine is built separately in libp11.

> the only way out is rebuilding wpa_supplicant with CONFIG_PKCS11_ENGINE_PATH pointed at libp11

I don't see the problem, why not just do that? Moreover, if set at build time it would also work for users that run wpa_supplicant manually.
