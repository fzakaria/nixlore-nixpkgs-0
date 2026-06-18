From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wf-config
Date: Thu, 18 Jun 2026 20:44:46 +0000
Message-ID: <527875.c4745980206@nixpkgs.nixlore.dev>
In-Reply-To: <527875@nixpkgs.nixlore.dev>
References: <527875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527875#issuecomment-4745980206
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It landed in `staging-next-26.05`, so after this PR it should be fixed for 26.05 at least… https://github.com/NixOS/nixpkgs/pull/528906

Not sure how to go about unstable since I don't understand the whole process either.
If it would be okay to cherry-pick the changes and make a PR targeting `staging-next` since this has been causing build failures for two months now.
