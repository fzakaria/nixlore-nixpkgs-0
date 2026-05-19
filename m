From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflas-ffpack, macaulay2: build with Accelerate on darwin
Date: Tue, 19 May 2026 16:15:32 +0000
Message-ID: <521859.c4489747190@nixpkgs.nixlore.dev>
In-Reply-To: <521859@nixpkgs.nixlore.dev>
References: <521859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521859#issuecomment-4489747190
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not super familiar with Apple development stuff.  Does the Accelerate stuff work on x86 architectures?  One of the tests is [failing](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/26103583206/job/76761153482#step:6:2952) on `x86_64-darwin`.  I haven't gotten all the way through the logs yet, but that seems like a good question to start with.

Edit:
Actually, this might not be the right question because it [looks like](https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/fflas-ffpack.x86_64-darwin/all) `fflas-ffpack` hasn't successfully built on `x86_64-darwin` this cycle.
