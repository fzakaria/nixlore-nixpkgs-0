From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.51.2 -> 3.53.1
Date: Fri, 22 May 2026 18:48:39 +0000
Message-ID: <519724.c4521868130@nixpkgs.nixlore.dev>
In-Reply-To: <519724@nixpkgs.nixlore.dev>
References: <519724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519724#issuecomment-4521868130
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's fine to not run a complete nixpkgs-review on these, but did you verify `nix-build -A sqlite.tests` at least? this would appear to regress the tinysparql test, in particular (though i only tested against master with this PR cherry-picked; maybe it would build against staging).
