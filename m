From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] workflows/eval: disable swap
Date: Wed, 06 Aug 2025 18:42:03 +0000
Message-ID: <431491.c3161204174@nixpkgs.nixlore.dev>
In-Reply-To: <431491@nixpkgs.nixlore.dev>
References: <431491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431491#issuecomment-3161204174
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this imply that we could have issues for PRs that are based on a commit which ran with the old chunksize, but then the PR itself (re)-runs CI with the new chunksize?

I don't think so. These kinds of problems normally only appear right around merge of such a change - or in the PR that does the change itself.

After a few minutes, any new workflow run will run with eval results that already include the change, both on the target branch and on the PR - so this is certainly not a problem that will persist.

I'd still like to understand what's happening, though.
