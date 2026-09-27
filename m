From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packages-info: index packages' desktop entries
Date: Sun, 27 Sep 2026 09:38:27 +0000
Message-ID: <556838.r5329764550@nixpkgs.nixlore.dev>
In-Reply-To: <556838@nixpkgs.nixlore.dev>
References: <556838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556838#pullrequestreview-5329764550
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

packages.json can be built with `nix build -f pkgs/top-level/release.nix tarball`

I can see how this information might be useful to consumers, and the data (even uncompressed) is 381M both before and after this change. 

I don't feel super confident reviewing in this part of the codebase, so I'd like someone more comfortable to chime in, but from my perspective this LGTM.

Reviewed-by: raboof <raboof@users.noreply.github.com>
