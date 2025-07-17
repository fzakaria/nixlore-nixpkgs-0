From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 20:13:57 +0000
Message-ID: <425831.r3030883396@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#pullrequestreview-3030883396
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm generally happy with these changes. The only thing I don't love is the persistence of `nixpkgs-review`. The shortened list means that anything that remains is going to be treated with higher importance by contributors, and:
1. Some people simply can't run `nixpkgs-review` on their local machine due to memory limitations (myself included)
2. `nixpkgs-review-gha` fixes the problem of not having enough RAM, but requires this automation to actually exist, when it doesn't currently exist in `nixpkgs`.

Most PRs are just version bumps, and I don't think we should recommend `nixpkgs-review` in somewhere as high-profile as the pull request template, especially with the above issues.

I apologize for blocking this on something that could be considered controversial. I only bring this up because at the current state of this, I think we'll get way more contributors thinking they have to run `nixpkgs-review` for their PR to be accepted - a tool that doesn't work on their machine.
