From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: disable failing tests
Date: Wed, 10 Sep 2025 16:21:38 +0000
Message-ID: <441734.c3275657017@nixpkgs.nixlore.dev>
In-Reply-To: <441734@nixpkgs.nixlore.dev>
References: <441734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441734#issuecomment-3275657017
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, however this is due to a kernel regression and those tests [cover "real" code](https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3239816312).

https://github.com/NixOS/nixpkgs/issues/438765

I'll close this since the kernel fix is making it's way back to stable branches now.
https://nixpk.gs/pr-tracker.html?pr=441680
