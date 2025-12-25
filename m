From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.uvloop: skip flakey test_cancel_post_init
Date: Thu, 25 Dec 2025 08:03:23 +0000
Message-ID: <473859.c3691108470@nixpkgs.nixlore.dev>
In-Reply-To: <473859@nixpkgs.nixlore.dev>
References: <473859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473859#issuecomment-3691108470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've done those retries in the current `staging-next`:
https://hydra.nixos.org/eval/1821387?filter=uvloop&compare=unstable

...so given the rebuild amount, I think we skip this change in the current iteration.
