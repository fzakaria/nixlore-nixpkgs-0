From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: pin boost to fix build
Date: Tue, 03 Mar 2026 22:04:57 +0000
Message-ID: <496084.c3993848151@nixpkgs.nixlore.dev>
In-Reply-To: <496084@nixpkgs.nixlore.dev>
References: <496084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496084#issuecomment-3993848151
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override would look like this, which should be roughly the same as what this PR does (assuming pkgs is unstable)
```nix
(pkgs.codeblocksFull.override { boost = pkgs.boost187; })
```
