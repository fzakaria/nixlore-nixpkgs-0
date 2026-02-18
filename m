From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Wed, 18 Feb 2026 21:54:41 +0000
Message-ID: <427528.c3923416816@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3923416816
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have NetworkManager handling ethernet, and don't have wireless networks configured since I don't use any, but I also have the read-only etc overlay enabled, which breaks the new service definition attempting to create `/etc/wpa_supplicant/imperative.conf`. This in turn breaks `nixos-rebuild switch` entirely.
