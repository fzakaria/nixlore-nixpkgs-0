From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.llvmlite: 0.44.0 -> 0.45.0rc1; python313Packages.numba: 0.61.2 -> 0.62.0rc1
Date: Wed, 03 Sep 2025 00:19:21 +0000
Message-ID: <437152.c3247219684@nixpkgs.nixlore.dev>
In-Reply-To: <437152@nixpkgs.nixlore.dev>
References: <437152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437152#issuecomment-3247219684
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use the actual release candidate tags, now that they exist, and to update the `python3Packages.librosa` patch in response to upstream feedback. The `python3Packages.scanpy` issue has been determined to be a Numba bug and should be fixed by the time of the final release. Given the scope of the regression, I think this should be okay to merge into unstable for now to drop the old LLVM, and so I consider this PR ready now. cc @mweinelt
