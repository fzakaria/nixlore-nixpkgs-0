From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2509.1 -> 2510
Date: Sat, 11 Oct 2025 07:57:26 +0000
Message-ID: <450537.c3393040522@nixpkgs.nixlore.dev>
In-Reply-To: <450537@nixpkgs.nixlore.dev>
References: <450537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450537#issuecomment-3393040522
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I based the PR off of a branch that didn't have the LLVM version bump in master. Fixed by rebasing on master and specifically pinning to `llvmPackages_20`.
