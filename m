From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Fri, 30 Jan 2026 19:47:37 +0000
Message-ID: <482629.c3825436723@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3825436723
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Running `nixpkgs-review` with `--post-result` flag might accelerate the process of merging.
> 
> It's running as we speak: 😉
> 
> https://github.com/gonsolo/nixpkgs-review-gha/actions

aarch64-darwin times out after 6h, acl2 tries to prove a lot in its testsuite.
The other three are ok I believe:
https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/21514751597
