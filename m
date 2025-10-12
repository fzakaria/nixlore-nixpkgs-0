From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2509.1 -> 2510
Date: Sun, 12 Oct 2025 19:43:23 +0000
Message-ID: <450537.c3395288808@nixpkgs.nixlore.dev>
In-Reply-To: <450537@nixpkgs.nixlore.dev>
References: <450537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450537#issuecomment-3395288808
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested llvmPackages_21 as well? AFAICS the API change was made in https://github.com/llvm/llvm-project/commit/30633f30894129919050f24fdd1f8f6bc46beae0 , which hasn't landed in any official release yet.

That's the default LLVM in Nixpkgs now I think. And it doesn't work, it causes the build failure mentioned above.
