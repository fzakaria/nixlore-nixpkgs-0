From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 18 Jan 2026 14:42:22 +0000
Message-ID: <480355.c3765366378@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3765366378
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also able to reproduce this issue, though installing `openssl_3` system-wide for me did not resolve the OpenSSL tls errors in the wpa_supplicant logs. I also tried with a overlay, having `wpa_supplicant` be build with `openssl_3` instead of `openssl`, and that did not fix the problem nor remove the tls error logs for me. :\
