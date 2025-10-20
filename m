From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: remove dependency on ksh
Date: Mon, 20 Oct 2025 16:20:45 +0000
Message-ID: <453514.c3422803519@nixpkgs.nixlore.dev>
In-Reply-To: <453514@nixpkgs.nixlore.dev>
References: <453514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453514#issuecomment-3422803519
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that `nix build -L 'github:Prince213/nixpkgs/push-kvwqmsrkmppy#bmake'` builds on [darwin-build-box.nix-community.org](https://nix-community.org/community-builders/), which includes both the package and a rebuild of aarch64-darwin stdenv.
