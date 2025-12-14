From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gpauth, gpclient: 2.4.6 -> 2.5.0; don't install .desktop on darwin; add booxter as maintainer
Date: Sun, 14 Dec 2025 19:46:50 +0000
Message-ID: <470816.c3651913507@nixpkgs.nixlore.dev>
In-Reply-To: <470816@nixpkgs.nixlore.dev>
References: <470816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470816#issuecomment-3651913507
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter thank you for your interest in wanting to maintain this package. I am very appreciative.
In order for the community to get comfortable with you, maybe we can do the following to ease you into the maintainership role.

1. Would you mind making a PR to bump `gpauth` and `gpclient` to the latest release? Right now, that is v2.5.0.
2. Lets work together to better unify the `gpauth` and `gpclient` packages, so that automation like #461110 does not fail by updating `gpauth` without updating `gpclient`'s `cargoHash`.
3. I suspect @jonringer 's suggestion here might help with achieving point 2, https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
