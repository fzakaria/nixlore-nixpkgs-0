From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Wed, 10 Dec 2025 16:15:19 +0000
Message-ID: <451424.r3563311218@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#pullrequestreview-3563311218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed as part of this PR, but I believe we should eventually move the `sed "s|$src/||g"` into Nix code. `meta.position` should just never return absolute paths to begin with...
