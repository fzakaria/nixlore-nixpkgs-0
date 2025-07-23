From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gradio-client: 0.10.1 -> 0.11.0 python3Packages.gradio: 5.29.0 -> 5.38.1
Date: Wed, 23 Jul 2025 22:21:49 +0000
Message-ID: <427872.c3110638952@nixpkgs.nixlore.dev>
In-Reply-To: <427872@nixpkgs.nixlore.dev>
References: <427872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427872#issuecomment-3110638952
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec, it looks like you're running nixfmt 1.0.0 locally, but nixpkgs ci still uses an older version of nixfmt (fixing that is happening in https://github.com/NixOS/nixpkgs/pull/427437).

If you use flakes, `nix fmt` should do the right thing.
