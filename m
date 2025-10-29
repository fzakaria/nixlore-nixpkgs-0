From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 29 Oct 2025 22:46:56 +0000
Message-ID: <456481.c3464660689@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3464660689
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I now committed a working JS version of the script as mentioned above, but can you help me integrate it? In particular I'd just like to have a buildable derivation for `ci/github-script` that produces a runnable `result/bin/github-script` executable for the `run` script. This will make it very easy to swap out calls to `request-reviewers.sh`.
