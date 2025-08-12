From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Tue, 12 Aug 2025 23:49:43 +0000
Message-ID: <431973.c3181547329@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3181547329
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea?

It fails fetching the submodule `external/cutlass` of `https://github.com/pytorch/fbgemm`. The branch `FBGEMM` of `https://github.com/jwfromm/cutlass` (referenced from `.gitmodules`) does not provide the `3ed8d2ec4ba35ef5d9d8353826209b6f868f63d3` commit (as expected by `git submodule status`).

Looking further for a good way to mitigate this.
