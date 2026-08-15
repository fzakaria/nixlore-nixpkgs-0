From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pihole-ftl: IPv6 ports do not work with `openFirewallWebserver`
Date: Sat, 15 Aug 2026 14:47:31 +0000
Message-ID: <553000.c5302745872@nixpkgs.nixlore.dev>
In-Reply-To: <553000@nixpkgs.nixlore.dev>
References: <553000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553000#issuecomment-5302745872
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that
https://github.com/NixOS/nixpkgs/blob/02e08985a27c65ffd33d434eeb2e660a2e4dc84d/nixos/modules/services/networking/pihole-ftl.nix#L472-L485
does not handle `[::]:<port>` (well enough)
