From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Upstream repackaged without changing versions, again
Date: Mon, 01 Jun 2026 23:40:49 +0000
Message-ID: <525089.c4597365700@nixpkgs.nixlore.dev>
In-Reply-To: <525089@nixpkgs.nixlore.dev>
References: <525089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525089#issuecomment-4597365700
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 26.05 stable is still broken, does it get backported automatically and I'm just anxious or is this something that was missed?

We don't backport _1password-gui updates to stable unless they are major bug fixes or security issues. But in this case, the Darwin package in `nixpkgs-26.05-darwin` branch is broken and that's an oversight on our part to not initiate a backport.
