From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 10:00:28 +0000
Message-ID: <452898.c3418148400@nixpkgs.nixlore.dev>
In-Reply-To: <452898@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#issuecomment-3418148400
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've force-pushed to update commit messages (and squash one more fix into the first commit), the review comments were educational...

I don't think the change to lib-override-helper.nix will cause many rebuilds, but I may have missed something. I assume nixpkgs-ci (or some other bot)  will automatically update the rebuild-* labels?
