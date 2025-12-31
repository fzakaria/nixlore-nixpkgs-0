From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 31 Dec 2025 17:16:51 +0000
Message-ID: <427528.c3702546912@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3702546912
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That line has existed since [pre-history](https://github.com/NixOS/nixpkgs/commit/fdab662659827).
I suppose you're using NetworkManager, which now enables `networking.wireless`, so those packages are being installed.
