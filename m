From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Fri, 08 Aug 2025 12:10:49 +0000
Message-ID: <428706.c3167672379@nixpkgs.nixlore.dev>
In-Reply-To: <428706@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#issuecomment-3167672379
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old PR run seems to be stuck here: https://github.com/NixOS/nixpkgs/actions/runs/16829073601/job/47672217906

I tried cancelling it, but that didn't change a thing. I guess we'll have to wait until this is killed after... 6 hours (?).

(This reminds me of putting more reasonable time-limits in place for all the CI jobs...)
