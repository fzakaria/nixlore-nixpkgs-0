From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.2.0 -> 1.2.1, llvmPackages_18 -> llvmPackages_22
Date: Sat, 01 Aug 2026 16:48:30 +0000
Message-ID: <546690.c5152399297@nixpkgs.nixlore.dev>
In-Reply-To: <546690@nixpkgs.nixlore.dev>
References: <546690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546690#issuecomment-5152399297
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you so much for getting that out so quickly! (sorry for giving you more work :p) we've unmarked it as broken on aarch64 since it seems to work just fine on my aarch64-linux. we don't have a darwin machine to test with but i'm inclined to go with the fact that y'all've tested it and we can make packaging changes if necessary. the comment refers back to llvm 11 which was a long time ago so i'm inclined to think whatever happened may have been fixed.
