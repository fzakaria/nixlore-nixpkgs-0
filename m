From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/lint-commits: support PRs with over 250 commits, check for "fixup!" commits
Date: Wed, 11 Feb 2026 19:18:54 +0000
Message-ID: <486796.c3886450234@nixpkgs.nixlore.dev>
In-Reply-To: <486796@nixpkgs.nixlore.dev>
References: <486796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486796#issuecomment-3886450234
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In lieu of re-testing:
```
> diff <(git log --format=%H --max-count=1231 dd3f3fd8fe0ebca96a104740525c46eb7b6ffdf6..a854f0a4ea7eccf8980580c2ab6b8feecba623a6) <(git rev-list --max-count=1231 dd3f3fd8fe0ebca96a104740525c46eb7b6ffdf6..a854f0a4ea7eccf8980580c2ab6b8feecba623a6)
> echo $?
0
```
