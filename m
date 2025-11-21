From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gonic: 0.18.0 -> 0.19.0
Date: Fri, 21 Nov 2025 20:07:29 +0000
Message-ID: <451920.c3564434997@nixpkgs.nixlore.dev>
In-Reply-To: <451920@nixpkgs.nixlore.dev>
References: <451920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451920#issuecomment-3564434997
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/451920/commits/8c0f2d94254f713ef9b8c53b7d8d37b21bd00edb didn't work out as it seems.

The nixosTest for this is also [failing in the CI of this PR](https://github.com/NixOS/nixpkgs/runs/53077256555) and [is since broken](https://hydra.nixos.org/build/314012751). I tried a fix in https://github.com/NixOS/nixpkgs/pull/463848, but it looks like doing this with DynamicUser might not be possible at all.
