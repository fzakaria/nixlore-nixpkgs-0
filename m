From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: build libLLVM with LTO by default (GCC fat-LTO)
Date: Mon, 24 Aug 2026 08:39:22 +0000
Message-ID: <532479.c5392730468@nixpkgs.nixlore.dev>
In-Reply-To: <532479@nixpkgs.nixlore.dev>
References: <532479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532479#issuecomment-5392730468
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build cost goes up noticeably, since fat objects compile everything twice.

... so, what is a typical amount it goes up?
I'm also dubious about the size comparison since with fat objects we'd also expect the size to go up. So what does the closure size increase look like?

With the current information in hand I'm defaulting to being against this. I think there needs to be more consideration of the build time cost and closure time cost, and there needs to be more persuasive information about the benefit (including how to reproduce said benefit).

The benefits as stated currently seem relatively weak to me (say, compared to the 20% perf notionally available by bolting clang for example). But what I'm asking for is more information about why this is being done and what the perceived benefits are, rather than outright rejecting this.
