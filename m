From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: unable to set PSKs with sops in addition to networkmanager
Date: Sun, 11 Jan 2026 17:27:46 +0000
Message-ID: <479042.c3735120027@nixpkgs.nixlore.dev>
In-Reply-To: <479042@nixpkgs.nixlore.dev>
References: <479042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479042#issuecomment-3735120027
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't even know this was possible. I think that with NetworkManager to configure network declaratively you're expected to use `networking.networkmanager.ensureProfiles`; this should work even if you use iwd instead of wpa_supplicant.
