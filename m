From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 10:50:21 +0000
Message-ID: <440410.c3261829419@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3261829419
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm always a little bit scared that using different versions of source built fallback and bindist GHC can obscure problems in the source built bootstrapping since that path is taken less. OTOH upgrading bindists is much riskier since they are more susceptible to weird issues as shown by 9.6.3…
