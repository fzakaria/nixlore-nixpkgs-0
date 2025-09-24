From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Wed, 24 Sep 2025 16:32:25 +0000
Message-ID: <441728.c3329790769@nixpkgs.nixlore.dev>
In-Reply-To: <441728@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#issuecomment-3329790769
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @hoh! Looks good, did you have the chance to run the test? My infra is in a messy state, I do not immediately have access to the required hardware...

Thank you! Yes, I have been running the test for a while and with every change. They take 80 seconds to run on my system.

> I tried to run it on a CUDA NixOS system and got this: (...)

Not sure what is going on there... I assume you built with the command above (that you initially provided).

My tests run on `NVIDIA Corporation AD102 [GeForce RTX 4090] (rev a1)`, CPU is AMD.
