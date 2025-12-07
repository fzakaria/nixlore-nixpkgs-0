From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: add patch to allow maude 3.5.1
Date: Sun, 07 Dec 2025 22:13:39 +0000
Message-ID: <467234.c3623572219@nixpkgs.nixlore.dev>
In-Reply-To: <467234@nixpkgs.nixlore.dev>
References: <467234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467234#issuecomment-3623572219
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: The CI is failing, but it is building correctly on my machine. This may be due to non-deterministic builds for Haskell packages.

I believe it's due to the ofborg timeout of 1h of build time. The GHC 9.6 dependencies of tamarin-prover aren't cached at the moment.
