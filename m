From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.RcppParallel: compile error on 2025.11 (v5.1.10)
Date: Sun, 11 Jan 2026 18:10:36 +0000
Message-ID: <479101.c3735234549@nixpkgs.nixlore.dev>
In-Reply-To: <479101@nixpkgs.nixlore.dev>
References: <479101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479101#issuecomment-3735234549
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you bisected it to the staging-next merge at #444862, which probably means this was caused by the LLVM 19 -> 21 update (#407738).
