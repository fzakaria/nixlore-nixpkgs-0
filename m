From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index-unwrapped: 0.1.9-unstable-2026-02-05 -> 0.1.9-unstable-2026-04-20
Date: Fri, 24 Apr 2026 07:26:14 +0000
Message-ID: <512954.r4168685098@nixpkgs.nixlore.dev>
In-Reply-To: <512954@nixpkgs.nixlore.dev>
References: <512954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512954#pullrequestreview-4168685098
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0f68b51886bde4014629e43d9be4b66cff450990 seems to have been made on 2026-04-19 but other than that LGTM.

Although I was the one who updated this package to 0.1.9-unstable-2026-02-05 I did so only out of necessity. And while nixpkgs can just use commits, some other people are still waiting for a proper release of nix-index with a fix for nushell: https://github.com/nix-community/nix-index-database/pull/164

So while this might be a good temporary fix to just use latest commits in nixpkgs, I think nix-index still has to make a proper release.

@figsoda @bennofs
