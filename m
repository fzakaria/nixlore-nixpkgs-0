From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-pathfinder: 1.9.0 -> 1.9.1
Date: Mon, 07 Dec 2026 23:18:09 +0000
Message-ID: <594531.r6231327877@nixpkgs.nixlore.dev>
In-Reply-To: <594531@nixpkgs.nixlore.dev>
References: <594531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594531#pullrequestreview-6231327877
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems like the only non refactor or doc change upstream is this

- https://github.com/NVIDIA/cuda-python/pull/3489
- https://github.com/NVIDIA/cuda-python/commits/main/cuda_pathfinder

It only affects windows so NixOS and linux should be good. I do not have a windows machine to test tho

Reviewed-by: 81reap <81reap@users.noreply.github.com>
