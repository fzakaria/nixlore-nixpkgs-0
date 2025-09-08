From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc91{0,2}: provide LLVM compatible assembler
Date: Mon, 08 Sep 2025 02:34:59 +0000
Message-ID: <440761.c3264376118@nixpkgs.nixlore.dev>
In-Reply-To: <440761@nixpkgs.nixlore.dev>
References: <440761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440761#issuecomment-3264376118
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `forceLlvmCodegenBackend` may need updating? Or just dropping – it looks like it is only used for 9.6.3, which seems like it won’t be long for this world anyway.
