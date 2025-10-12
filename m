From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Sun, 12 Oct 2025 04:55:14 +0000
Message-ID: <450602.rc2423335640@nixpkgs.nixlore.dev>
In-Reply-To: <450602.patch.2f901e22b67f@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.patch.2f901e22b67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2423335640
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix

Since this PR is effectively reverting 21c5e94d2907537c5e16e3b493f15e6703b1dc11, we can also revert the changelog line (L59) to use `tag` again: `"v${version}"` -> `"${src.tag}"`
