From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adios2: build fails on aarch64-darwin
Date: Sun, 24 Aug 2025 16:45:34 +0000
Message-ID: <436510.c3218230476@nixpkgs.nixlore.dev>
In-Reply-To: <436510@nixpkgs.nixlore.dev>
References: <436510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436510#issuecomment-3218230476
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t suppose you know the exact compiler output it’s unhappy about? I think that we should only be passing `-fmacro-prefix-map=…` to C compilers in general, so I’m guessing that this is one of the `cc-wrapper` flag files and we’re mixing language flags when we shouldn’t be.
