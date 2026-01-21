From: "GwendalBeaumont" <GwendalBeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Wed, 21 Jan 2026 12:14:30 +0000
Message-ID: <480355.c3777775207@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3777775207
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, given this line:

```
jan 21 10:56:40 nixos wpa_supplicant[2311]: OpenSSL: openssl_handshake - SSL_connect error:0A000086:SSL routines::certificate verify failed
```

I am assuming something is wrong on the verification side. This might be related to this issue or something completely different.
