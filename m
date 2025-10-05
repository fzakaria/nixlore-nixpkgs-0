From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add edge IP version option
Date: Sun, 05 Oct 2025 21:05:52 +0000
Message-ID: <448934.r3302540433@nixpkgs.nixlore.dev>
In-Reply-To: <448934@nixpkgs.nixlore.dev>
References: <448934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448934#pullrequestreview-3302540433
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! I left a couple of comments.

One more thing: both of the commits here should be squashed into one, and since this is a NixOS module change, the commit and PR titles should begin `nixos/cloudflared:`. We don't include "fix()" or "feat()" in our commit messages, so something like `nixos/cloudflared: add edge IP version option` would be a good choice for the squashed commit message.
