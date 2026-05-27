From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: Documentation changes
Date: Wed, 27 May 2026 22:07:56 +0000
Message-ID: <509127.c4559051175@nixpkgs.nixlore.dev>
In-Reply-To: <509127@nixpkgs.nixlore.dev>
References: <509127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509127#issuecomment-4559051175
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for asking in the mailing list. From my limited time looking into TPM stuff, a lot of the information is very out-of-date since most vendors end up building their own solutions; it will be good to have those references updated at the very least.

As far as the tss user goes, I believe that group membership does allow the resetting of the chip which could be an issue. IIRC Windows has a nicer permission system on their TCTI interface to prevent that, but given that Linux doesn’t it may be best to still recommend users to only add the tss group to system services.
