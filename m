From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-fstar: init at 0.1.0
Date: Sat, 14 Mar 2026 07:29:17 +0000
Message-ID: <499745.r3948349959@nixpkgs.nixlore.dev>
In-Reply-To: <499745@nixpkgs.nixlore.dev>
References: <499745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499745#pullrequestreview-3948349959
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`version` should be `0-unstable-YYYY-MM-DD` (where date is the commit date of the revision) since upstream haven't released any version.
`url` should point to repository and `rev` to specify which revision you want to fetch.

like this:
https://github.com/NixOS/nixpkgs/blob/6829310fc86d4645fbd4d8301629195cafb53f96/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix#L11-L21
