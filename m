From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridgectl: patch to fix 'yabridgectl set'
Date: Fri, 10 Apr 2026 23:55:14 +0000
Message-ID: <507687.r4092932108@nixpkgs.nixlore.dev>
In-Reply-To: <507687@nixpkgs.nixlore.dev>
References: <507687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507687#pullrequestreview-4092932108
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a question, as it's been so long since there's been a major release, would it be feasible here to just set nixpkgs to track the latest commit on master, bumping the package version of this and `yabridge` to some `5.1.1-unstable-2026-04-11`? Something like what pystring does [here](https://github.com/NixOS/nixpkgs/blob/f5d19d58f2d1ec30f2a8408a45014fbb87b6b146/pkgs/by-name/py/pystring/package.nix#L12)? Would mean that any other fixes for bugs that have been sitting around hit us as well, instead of just this one.

Edit: Checking the yabridge repository, it hasn't been updated since november last year, so the version can probably just be set to `5.1.1-unstable-2025-11-18` if you do go ahead and use the latest master commits.
