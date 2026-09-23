From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 23 Sep 2026 22:36:23 +0000
Message-ID: <557896.c5804093570@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5804093570
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [5776a35](https://github.com/NixOS/nixpkgs/commit/5776a35d7a795f54ed224886cc291c80cfcd5533) darwin.ICU: add Linux as a supported platform
> 
> It doesn't seem to build, though: https://hydra.nixos.org/build/346563481/step/3/log/tail (just FYI, noticed among larger failures in terms of job count getting blocked)

Huh. That’s interesting. It was building at the time this merged, and my Swift 6.3.3 and Swift 6.4 branches are building on staging as of this Sunday morning. Was there a Glibc bump in the last few days?

Oh. https://github.com/NixOS/nixpkgs/pull/557451 was merged yesterday. That’s probably it. I’ll work on a patch.
