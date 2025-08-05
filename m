From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 14:01:46 +0000
Message-ID: <431146.c3155369331@nixpkgs.nixlore.dev>
In-Reply-To: <431146@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#issuecomment-3155369331
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the merge queue essentially means that we would take away the ability from committers to bypass "required status checks" in PRs, see discussion in https://github.com/NixOS/org/pull/149#discussion_r2254211620.

This shouldn't stop this PR from being merged, though. It's rather simple and the remaining discussion is only about how to actually the implement the branch ruleset (for now).
