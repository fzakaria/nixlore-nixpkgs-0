From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: added EAP-PEAP
Date: Wed, 06 Aug 2025 20:36:28 +0000
Message-ID: <431081.c3161531290@nixpkgs.nixlore.dev>
In-Reply-To: <431081@nixpkgs.nixlore.dev>
References: <431081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431081#issuecomment-3161531290
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao Is your PR intended to fix the strongswan.conf bug as well? I can test your PR later on against my EAP-PEAP VPN, but whether it is or not will change the way I test it. I probably should have spun off the strongswan.conf stuff, but in order to test this PR on my system which is using NetworkManager, I had to deal with that bug.

It contains half of this PR, the `--enable-eap-peap`, I can cherry pick the nixos module changes on top of it.
