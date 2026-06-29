From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: restore extraGrammars
Date: Mon, 29 Jun 2026 02:42:01 +0000
Message-ID: <536475.r4588614763@nixpkgs.nixlore.dev>
In-Reply-To: <536475@nixpkgs.nixlore.dev>
References: <536475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536475#pullrequestreview-4588614763
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was going to say that one should almost always prefer `overrideScope` wrt modifying package set, but it seems the tree-sitter pkgset does not use that, and uses an ad-hoc extension API. 

Looks good.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
