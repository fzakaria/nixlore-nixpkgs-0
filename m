From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-relevant-history: standardize version format; add updateScript
Date: Tue, 23 Sep 2025 00:22:53 +0000
Message-ID: <444752.c3321970167@nixpkgs.nixlore.dev>
In-Reply-To: <444752@nixpkgs.nixlore.dev>
References: <444752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444752#issuecomment-3321970167
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas That uses the default [nix-update](https://github.com/Mic92/nix-update) script, which defaults to stable versioning. If you want to invoke the passthru.updateScript (as r-ryantm will), you need to pass nix-update the `-u` option like so: `nix-shell -p nix-update --run "nix-update -u git-relevant-history"`
