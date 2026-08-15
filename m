From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waterfox: init at 6.6.17
Date: Sat, 15 Aug 2026 04:51:55 +0000
Message-ID: <552815.c5300608827@nixpkgs.nixlore.dev>
In-Reply-To: <552815@nixpkgs.nixlore.dev>
References: <552815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552815#issuecomment-5300608827
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few issues:
* In nixpkgs we use rebasing, not merging, in PRs. Please drop the merge commit and rebase on master if needed.
* You don't need to rebase unless there's a merge conflict or a commit that you really depend on.
* In general, do aim to pass CI.
~~* I doubt the benefit of adding more load on infra for another bespoke browser build.~~
