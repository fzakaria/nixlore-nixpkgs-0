From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tor: 0.4.9.12 -> 0.4.9.13
Date: Thu, 24 Sep 2026 12:18:12 +0000
Message-ID: <566401.r5304281155@nixpkgs.nixlore.dev>
In-Reply-To: <566401@nixpkgs.nixlore.dev>
References: <566401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566401#pullrequestreview-5304281155
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. the same update is running fine on my unstable clients and relay. on this branch, verified the usage of `tor` as a SOCKS5 proxy for curl, a standalone proxy for Tor Browser, and in a mini-network in the nixos test.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
