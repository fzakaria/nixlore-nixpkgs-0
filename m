From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2509.1 -> 2510
Date: Sun, 12 Oct 2025 23:47:50 +0000
Message-ID: <450537.c3395476875@nixpkgs.nixlore.dev>
In-Reply-To: <450537@nixpkgs.nixlore.dev>
References: <450537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450537#issuecomment-3395476875
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I changed the PR to use LLVM 20 instead of 21 so it builds. If you swap in the code the 3 usages of `llvmPackages_20` to `llvmPackages_21` (or just `llvmPackages`) it will fail.
