From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.114 -> 1.0.118
Date: Wed, 02 Dec 2026 08:55:52 +0000
Message-ID: <596417.c7340124267@nixpkgs.nixlore.dev>
In-Reply-To: <596417@nixpkgs.nixlore.dev>
References: <596417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596417#issuecomment-7340124267
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...well that's not great.

Just tested with `NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:r-ryantm/nixpkgs/5de5bdcb8942ba3dd4624cb90e9b40b86e0f72a1#github-copilot-cli`. Built fine, seemed to start fine, but I couldn't get past the "do you trust this directory" prompt at start-up.

Further testing required. *Hopefully* it's something weird about my environment and not a more fundamental problem.

(I also really wish GitHub would slow down with these updates.)
