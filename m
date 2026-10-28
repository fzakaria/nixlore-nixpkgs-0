From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Wed, 28 Oct 2026 14:13:49 +0000
Message-ID: <563759.r5684067129@nixpkgs.nixlore.dev>
In-Reply-To: <563759@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#pullrequestreview-5684067129
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Been using the PR for a few days and everything works great for me (don't use the mcp server itself, but the skill and cli).

Will not build on current unstable, because of https://github.com/NixOS/nixpkgs/pull/578265 (at least with withSemantic=true;, since that needs chromadb, which is broken because of groundhog). But this is not the problem of this PR.

Reviewed-by: axodentally <axodentally@users.noreply.github.com>
