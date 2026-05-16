From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: avoid cpuinfo in build
Date: Sat, 16 May 2026 12:29:54 +0000
Message-ID: <520713.c4466850804@nixpkgs.nixlore.dev>
In-Reply-To: <520713@nixpkgs.nixlore.dev>
References: <520713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520713#issuecomment-4466850804
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, that seems reasonable. It'd be more involved than this PR though, since if I understand correctly, it'd require a patch to `setup.py` to disable the CPU probing; and I'm guessing it'd also require some other patch to disable tests in cases where the target machine has those CPU features but the build machine doesn't?

My personal preference would be to merge this PR first (to fix the Hydra build) and then do your more sophisticated suggestion as a followup.
