From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.7.0 -> 1.7.1
Date: Wed, 17 Jun 2026 15:12:52 +0000
Message-ID: <532487.r4516978500@nixpkgs.nixlore.dev>
In-Reply-To: <532487@nixpkgs.nixlore.dev>
References: <532487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532487#pullrequestreview-4516978500
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good.  I built locally on x86-64 and everything worked fine when I upgraded my aarch64 server.

Frustratingly, I ran into the inconsistent hashes nix bug when trying to rebase this on top of some other revision.  I don't know if that revision had the git gc fix or not.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
