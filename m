From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Thu, 27 Aug 2026 11:30:57 +0000
Message-ID: <550650.c5438341161@nixpkgs.nixlore.dev>
In-Reply-To: <550650@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#issuecomment-5438341161
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the wireless chapter needs to be updated, particularly because it's currently recommending to disable hardening for tmp or other hardware tokens: https://github.com/NixOS/nixpkgs/blob/4083a0d5079724eedff8f6a1e61e182aa4c93e88/nixos/doc/manual/configuration/wireless.section.md?plain=1#L217
