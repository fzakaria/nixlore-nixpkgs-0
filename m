From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpaper: enable tests
Date: Thu, 12 Feb 2026 15:10:34 +0000
Message-ID: <489012.c3891514392@nixpkgs.nixlore.dev>
In-Reply-To: <489012@nixpkgs.nixlore.dev>
References: <489012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489012#issuecomment-3891514392
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the tests run in parallel? They take 5 minutes.
> 
> ```
> checkPhase completed in 5 minutes 31 seconds
> ```

To my knowledge, `pytest` runs tests sequentially. Is it worth to get parallelization in there, for example with `pytest-xdist`? I'm by no means an expert here, just repeating quick google results :)
