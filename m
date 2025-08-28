From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Thu, 28 Aug 2025 19:21:45 +0000
Message-ID: <437407.c3234676906@nixpkgs.nixlore.dev>
In-Reply-To: <437407@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407#issuecomment-3234676906
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, this would only be a temporary fix for now less than a week. We can't merge any PRs touching the packages that the two remaining maintainers without `githubId` are maintaing, at least not without by-passing failing CI. But that should be fine.
