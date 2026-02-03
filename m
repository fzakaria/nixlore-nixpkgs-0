From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 03 Feb 2026 15:49:01 +0000
Message-ID: <427528.c3842116354@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3842116354
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR breaks using the iwd NetworkManager backend in conjunction with networking.wireless.networks

Similarly to https://github.com/NixOS/nixpkgs/issues/479042#issuecomment-3740121721, please don't do this: it worked mostly by accident and has never been tested. When using NetworkManager you should configure networks declaratively with `networking.networkmanager.ensureProfiles`.
