From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 29 Oct 2025 12:39:31 +0000
Message-ID: <456481.r3393111719@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#pullrequestreview-3393111719
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just skimmed the code quickly, the two biggest issues we need to sort out:
- This introduces a lot of new bash code, which is against our [policy](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#github-specific-code) on new CI code.
- We will need to see how to deal with https://github.com/NixOS/nixpkgs/pull/450864, which currently changes the social contract of Nixpkgs massively, imho.

Also found a specific change that would currently break the labeler.

Blocking this PR, so that it's not accidentally merged.
