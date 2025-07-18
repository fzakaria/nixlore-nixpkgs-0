From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify our stance on `nixpkgs-review`
Date: Fri, 18 Jul 2025 15:07:58 +0000
Message-ID: <426408.c3089800130@nixpkgs.nixlore.dev>
In-Reply-To: <426408@nixpkgs.nixlore.dev>
References: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3089800130
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Some people simply can't run nixpkgs-review on their local machine due to memory limitations

I don't understand why that's still being said. It's just wrong, imho. `nixpkgs-review` defaults to taking eval results from GitHub Actions and doesn't need much memory for that. Am I missing anything?

> 2\. As an alternative to alleviate memory issues, `nixpkgs-review-gha` provides the ability to automate this through Github Actions. This fixes the problem of not having enough RAM, but requires this automation to actually exist.

No, `nixpkgs-review-gha` doesn't solve the memory problem (GHA Eval does, see above), but solves the "I don't have access to all 4 platforms to test builds" problem.
