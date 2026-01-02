From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Fri, 02 Jan 2026 05:17:35 +0000
Message-ID: <475582.c3704480095@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3704480095
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as above, and per [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/1ae24ead51f0921cd588c25719be594087b075f8/pkgs/README.md), this cannot be merged as-is

Since no one is willing to step up from the committer side to click a merge button, I guess we are at an impasse.

> a committer would still be required for updates that require manual changes (e.g. adding/dropping a patch

It's not a from-source build, there will likely never be a patch.

> changing a dependency, etc.),

Changes like adding new dependencies (in the rare cases that that would be needed) are not security-critical but rather around any new feature that upstream would develop, and the security-critical version bumps could be merged in the meantime.

Again, I find it ironic that committers are willing to put their own egos in the way and intentionally rule-lawyer to make packages more insecure.
