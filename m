From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config, fetchNpmDeps: add npmRegistryOverrides
Date: Mon, 01 Dec 2025 14:54:15 +0000
Message-ID: <447451.c3596993993@nixpkgs.nixlore.dev>
In-Reply-To: <447451@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451#issuecomment-3596993993
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, GitHub doesn't do it automatically - that would be a great thing. Either the contributor can do it, or you can push to the contributors branch as well. You can checkout their PR with `gh pr checkout 123456`.

> would it be feasible to add a check for fixup commits?

Yes, certainly. In general, a check for commit message has been wished for for a long time - and I also have it on my own list of things to do.... *eventually*. I think there is also an issue somewhere. If you'd like to give it a try, feel free to do so. I imagine this going into `ci/github-script/commits.js`, which currently only checks cherry-picks, but could be extended to check all kinds of commits.
