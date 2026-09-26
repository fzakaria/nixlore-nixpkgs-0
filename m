From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.llvm (staging-next)
Date: Sat, 26 Sep 2026 07:15:26 +0000
Message-ID: <565696.c5844187440@nixpkgs.nixlore.dev>
In-Reply-To: <565696@nixpkgs.nixlore.dev>
References: <565696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565696#issuecomment-5844187440
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sempiternal-aurora does the arm64e_x1 support patch depend on other changes in ~22.1.0 or could it be back ported to 22.0.0? I don't have access to hardware to attempt a test.
> 

Afaik only the textapi changes, which we already apply to 21 and below. Not sure if it's already in 22.0.0, so you may need to change when that's applied.

Edit: to be clear, nothing stopping it from being changed to apply to llvm 20.0.0, so feel free to rewrite it if needed.
