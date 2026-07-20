From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: unstable-2022-03-27 -> 8
Date: Mon, 20 Jul 2026 23:46:31 +0000
Message-ID: <543815.r4739813072@nixpkgs.nixlore.dev>
In-Reply-To: <543815@nixpkgs.nixlore.dev>
References: <543815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543815#pullrequestreview-4739813072
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Now that we're using a conforming versioning scheme, please set `passthru.updateScript = nix-update-script { };` (and add nix-update-script to the argument attrs).
