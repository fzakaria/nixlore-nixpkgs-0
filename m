From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Sat, 20 Dec 2025 10:42:31 +0000
Message-ID: <472492.c3677711097@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-3677711097
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ancient runes speak of mystical `OPENSSL_CONF` environmental magic. Have you tried that?

https://github.com/openssl/openssl/blob/d78e642f288a38a057b242ef481914deeead7b6c/crypto/conf/conf_mod.c#L644-L652
