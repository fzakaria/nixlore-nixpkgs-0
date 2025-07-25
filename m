From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Fri, 25 Jul 2025 17:42:26 +0000
Message-ID: <426875.c3119712011@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3119712011
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Unable to reproduce locally. Cloning the PR and running `nix-shell --run treefmt` returns successfully.
I can’t tell if it’s grabbing the same commit. I have 3e9c7e5c0dabf27e365d553630990a64a1f340ab locally, but I don’t see that hash in the logs.
Rebase on master, run `nix fmt`, force push again.
If it doesn’t resolve itself from that, ping `@NixOS/nix-formatting`
