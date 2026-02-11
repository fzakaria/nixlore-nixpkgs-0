From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: rewrite git URLs in package.json
Date: Wed, 11 Feb 2026 13:35:42 +0000
Message-ID: <489040.c3884486691@nixpkgs.nixlore.dev>
In-Reply-To: <489040@nixpkgs.nixlore.dev>
References: <489040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489040#issuecomment-3884486691
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The more this PR is "progressing" I feel it diverges and becomes too complex.
> 
> I tend to agree and am totally fine with just closing this. In particular because I'm not an expert in any of these things and therefore can't authoritatively vouch for these changes.

OK, then I'm reverting #488109 here:

- https://github.com/NixOS/nixpkgs/pull/489414

After the above will be merged the correct thing to do will be to apply in this PR both the changes of #488109 and your changes in the same commit, and it'll be easier to test them. We can also apply here as a commit the `graphest: 1.9.2-unstable* -> 1.9.2` commit to test the changes further.

> The only upside is that I've built all packages using `yarnConfigHook` and they all pass, which gives me some comfort that these changes aren't entirely incorrect.

If you wish so, maybe you can generate a Nixpkgs-review report once https://github.com/NixOS/nixpkgs/pull/489414 is merged and this PR has merge conflicts fixed as described above.
