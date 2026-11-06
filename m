From: "ebiggers" <ebiggers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Fri, 06 Nov 2026 03:53:15 +0000
Message-ID: <583203.c6676409063@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6676409063
X-GitHub-Login: ebiggers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm, this is with upstream `iwd`?  `L_AEAD_CIPHER_AES_GCM` never appears in the `iwd` source code, and earlier the `iwd` maintainer had confirmed the full list of needed algorithms without `gcm(aes)` on it (https://lore.kernel.org/iwd/bcbbef00-5881-421b-8892-7be6c04b832d@gmail.com/)
