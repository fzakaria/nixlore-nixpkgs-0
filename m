From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Sun, 26 Jul 2026 12:12:15 +0000
Message-ID: <427528.c5083411019@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-5083411019
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `networking.supplicant` is AFAIK unmaintained and it's also not ideal to have two modules for the exact same software. As noted [here](https://github.com/NixOS/nixpkgs/pull/484773/changes#r2737745048) it's actually possible to use `networking.wireless` for wired 802.1X, it's just undocumented and untested.

I can't help much because I have never had to use 802.1X. If you want to tackle this, though, I can help reviewing your PR.
