From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 7.0.3 -> 7.0.4
Date: Tue, 08 Dec 2026 17:18:24 +0000
Message-ID: <599470.r6245729059@nixpkgs.nixlore.dev>
In-Reply-To: <599470@nixpkgs.nixlore.dev>
References: <599470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599470#pullrequestreview-6245729059
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review on x86_64-linux: 1 package built (redmine), no failures.

I verified the diff regenerates identically from upstream 7.0.4 (Gemfile/gemset.nix match my locally generated ones byte-for-byte — my closed duplicate #599406), and the four nixosTests.redmine variants (restart, sqlite3, pgsql, mysql) pass on the equivalent tree.

Made with the help of an LLM.

Reviewed-by: megheaiulian <megheaiulian@users.noreply.github.com>
