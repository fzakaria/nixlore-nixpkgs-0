From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/nix-prefetch-git/common-updater-scripts: escape values going into sed scripts
Date: Wed, 09 Dec 2026 19:34:37 +0000
Message-ID: <599855.c7563343827@nixpkgs.nixlore.dev>
In-Reply-To: <599855@nixpkgs.nixlore.dev>
References: <599855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599855#issuecomment-7563343827
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I hate this. `sed` is just not the right tool for this sort of job, for exactly this reason.

But perfect is the enemy of good. I'll add this to my stack to review.

(Really, I'd like to either get the `replace` binary that's included in mariadb accessible without the other 300MB that package includes, and/or get the `replace-literal` binary in the `replace` package issued with a clear license. But those are both bigger projects.)
