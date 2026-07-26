From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 26 Jul 2026 17:32:50 +0000
Message-ID: <545903.r4782215707@nixpkgs.nixlore.dev>
In-Reply-To: <545903@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#pullrequestreview-4782215707
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#502056 encourages _not to_ add `passthru.updateScript`.  We should revert that encouragement.  In that regard, this PR is good.

However, this PR should not give `nix-update`, one updater among many, too much privilege when reverting that encouragement.
