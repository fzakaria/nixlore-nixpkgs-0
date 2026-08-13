From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{casatools,casatasks}: 6.7.5.18 -> 6.7.6.14
Date: Thu, 13 Aug 2026 15:33:46 +0000
Message-ID: <552310.c5282518543@nixpkgs.nixlore.dev>
In-Reply-To: <552310@nixpkgs.nixlore.dev>
References: <552310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552310#issuecomment-5282518543
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure is due to casacore failing to build which is true on hydra.
https://hydra.nixos.org/build/328368134
