From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use llvmPackages_20 on aarch64-darwin
Date: Tue, 28 Oct 2025 02:39:14 +0000
Message-ID: <456351.c3454284025@nixpkgs.nixlore.dev>
In-Reply-To: <456351@nixpkgs.nixlore.dev>
References: <456351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456351#issuecomment-3454284025
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just "important". This *was* the link I was supposed to paste, it's a typo. :)

I am also going to move this special case for LLVM 20 into the builder helper function because looks like there are still some scenarios when at least some build inputs will be 21 despite the override (specifically for LTO).
