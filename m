From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambu-studio: 02.08.00.50 -> 02.08.02.61
Date: Tue, 17 Nov 2026 01:03:45 +0000
Message-ID: <561180.c6934474096@nixpkgs.nixlore.dev>
In-Reply-To: <561180@nixpkgs.nixlore.dev>
References: <561180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561180#issuecomment-6934474096
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have 02.09.01.70 building on top of your two commits: https://github.com/kleinbem/nixpkgs/commits/bambu-studio-2.9.1

2.9 makes the OpenMeshCraft boolean backend required, and upstream's deps build downloads it at configure time, so the commit adds it as a small derivation next to the package (the exact commit upstream pins, with the nixpkgs eigen/parallel-hashmap/oneTBB). Tested on x86_64-linux: slicing gives the same result as 02.08 and I sliced and printed a model from the GUI. It builds on aarch64-linux too.

Feel free to cherry-pick it into this PR. If you'd rather not, I can open a separate PR that keeps your commits.
