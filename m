From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Sat, 15 Nov 2025 06:17:16 +0000
Message-ID: <454660.c3536083602@nixpkgs.nixlore.dev>
In-Reply-To: <454660@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#issuecomment-3536083602
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) to run `nixpkgs-review` on platforms that are unavailable to me, and the [build I ran](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19374104510/job/55437092655) timed out on `x86_64-linux` because it had to compile a lot of things, so I ran it on my machine, instead. This said, the `chipsec` executable seems to be building successfully on [aarch64-darwin](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19374104510/job/55437092655#step:9:30), [x86_64-darwin](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19374104510/job/55437092693#step:9:30) and [aarch64-linux](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19374104510/job/55437092660#step:9:31).

This looks really good, @EclStas. If you'd just squash all the commits, as per [the commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), I think this would be ready to be merged.
