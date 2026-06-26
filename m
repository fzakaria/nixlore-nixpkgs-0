From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Fri, 26 Jun 2026 23:22:52 +0000
Message-ID: <533376.c4814063958@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4814063958
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting #519600 resolves the 26.05 conflicts, but 25.11 does not have `meta.problems`.

For 25.11, I think we can apply 7cc4d7dea8843ae0176e465f333587e0b657b042 as a stub `config.attrPathsDisallowedForInternalUse` option that has no effect, then we can backport the `ci/` tree changes without backporting the other `pkgs/` changes.
