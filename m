From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix Scudo allocator due to LLVM update
Date: Sat, 20 Sep 2025 15:26:59 +0000
Message-ID: <444605.c3315053243@nixpkgs.nixlore.dev>
In-Reply-To: <444605@nixpkgs.nixlore.dev>
References: <444605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444605#issuecomment-3315053243
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reapplied in https://github.com/NixOS/nixpkgs/pull/444670 to batch up the mass rebuild from the LLVM change. It should reach `master` in a couple of weeks. The NixOS parts could be cherry‐picked to `master` to get the fix out sooner; I’ll happily merge a PR to do that, or if you want me to handle it let me know and I’ll try to get to it.
