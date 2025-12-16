From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Tue, 16 Dec 2025 00:07:24 +0000
Message-ID: <451424.c3658113456@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#issuecomment-3658113456
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not needed as part of this PR, but I believe we should eventually move the `sed "s|$src/||g"` into Nix code. `meta.position` should just never return absolute paths to begin with...

Tried some stuff but wasn't happy with the results I got. Will probably not do the change in this PR.
