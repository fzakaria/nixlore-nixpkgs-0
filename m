From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Sat, 11 Oct 2025 16:52:08 +0000
Message-ID: <450602.c3393496934@nixpkgs.nixlore.dev>
In-Reply-To: <450602@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#issuecomment-3393496934
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The amount of rebuilds is below the standard amount of rebuilds necessitating going through staging, and from my knowledge of the packages that depend on `python3.pkgs.tree-sitter`, these packages are not very expensive to build, so I think I'll keep it targeting `master`, also to keep things simpler.
