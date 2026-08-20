From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] tree-sitter-grammars.tree-sitter-*: init various
Date: Thu, 20 Aug 2026 02:21:20 +0000
Message-ID: <540679.c5350412367@nixpkgs.nixlore.dev>
In-Reply-To: <540679@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679#issuecomment-5350412367
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a valid point but I need these for #540253. Moreover, I think these can be fixed in-tree with `excludeBrokenTreeSitterJson` so it's possible for someone to fix those builds failure in the future (unfortunately it's not of interest to me now).
