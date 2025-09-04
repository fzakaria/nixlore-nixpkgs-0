From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Thu, 04 Sep 2025 10:08:06 +0000
Message-ID: <439791.c3252927341@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3252927341
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can simply do `nix-shell -A coqPackages_9_0.bignums` (or `nix-shell -A rocqPackages_9_0.bignums` if you don't need the coq wrappers, since bignums already has a proper rocq package)
