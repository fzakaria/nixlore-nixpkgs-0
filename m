From: "humoflife" <humoflife@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.40.3 -> 0.56.0, upbound-main: 0.41.0-0.rc.0.152.g4da0ccab -> 0.57.0-9-g82577d52
Date: Tue, 01 Dec 2026 23:54:44 +0000
Message-ID: <585961.c7329918533@nixpkgs.nixlore.dev>
In-Reply-To: <585961@nixpkgs.nixlore.dev>
References: <585961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585961#issuecomment-7329918533
X-GitHub-Login: humoflife
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-darwin (macOS 27.2, Nix 2.36.0):

`NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:savyajha/nixpkgs/upbound-main-update#upbound -- version`

reports v0.56.0 (commit c21e446e), matching the upstream release binary from cli.upbound.io. LGTM from the Upbound side.
