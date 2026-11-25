From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 19:03:52 +0000
Message-ID: <593220.r6063346843@nixpkgs.nixlore.dev>
In-Reply-To: <593220@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#pullrequestreview-6063346843
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not a blocker here, but for the future: since upstream upki now has well-hardened systemd units, we could migrate the nixos module to just use those units directly with `systemd.packages` instead of bringing our own. would prevent any future divergence and help take advantage of any upstream improvements.
