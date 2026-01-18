From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow configuring gmp when cross compiling
Date: Sun, 18 Jan 2026 16:58:54 +0000
Message-ID: <481162.c3765495047@nixpkgs.nixlore.dev>
In-Reply-To: <481162@nixpkgs.nixlore.dev>
References: <481162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481162#issuecomment-3765495047
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we are going to flip the default for any platforms we'll need to add another subset next to `native-bignum`, so the gmp code path can still be accessed in a reasonable way.
