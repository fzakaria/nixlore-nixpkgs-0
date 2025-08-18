From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 14:55:09 +0000
Message-ID: <434642.c3197273254@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#issuecomment-3197273254
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you test the Mathematica build @rafaelrc7?

Since this is an `autoPatchelfHook` thing, you’d probably have to run it and exercise whatever Mathematica’s LLVM‐related functionality is to test it. https://github.com/NixOS/nixpkgs/pull/379273 implies to me that either it’s not very picky or people aren’t really using that functionality. To be honest we could just unpin it and let it use whatever LLVM binary code it ships with; there’s only so much binary package patching you can do before it gets a bit silly…
