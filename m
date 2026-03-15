From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Many) Haskell packages relying on c2hs for bindings break with gcc15/C23 default
Date: Sun, 15 Mar 2026 12:48:10 +0000
Message-ID: <478368.c4062924605@nixpkgs.nixlore.dev>
In-Reply-To: <478368@nixpkgs.nixlore.dev>
References: <478368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478368#issuecomment-4062924605
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is running into this downstream, passing `--c2hs-options=--cppopts=-std=gnu17` as a configure flag to Cabal will make everything behave as it did with GCC 14.
