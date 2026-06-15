From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gfan: 0.6.2->0.7, license update
Date: Mon, 15 Jun 2026 14:21:54 +0000
Message-ID: <531438.c4708903467@nixpkgs.nixlore.dev>
In-Reply-To: <531438@nixpkgs.nixlore.dev>
References: <531438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531438#issuecomment-4708903467
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `x86_64-linux`, Sage is running into an unrelated issue (per @collares).  For the other systems, something more interesting is happening.  It looks like the same Linbox test is failing for [`aarch64-linux`](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/27505678762/job/81296358481#step:6:5183) and [`aarch64-darwin`](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/27505678762/job/81296358493#step:6:9186).  It also looks like Linbox hasn't built on the unstable branch since well before the 26.05 split (see [here](https://hydra.nixos.org/build/329597096)), and also doesn't depend on Gfan, so I don't think this is concerning either.
