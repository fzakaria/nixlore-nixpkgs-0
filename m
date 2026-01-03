From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: webcord
Date: Sat, 03 Jan 2026 09:16:18 +0000
Message-ID: <476071.c3706917071@nixpkgs.nixlore.dev>
In-Reply-To: <476071@nixpkgs.nixlore.dev>
References: <476071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476071#issuecomment-3706917071
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never really understood why npm-deps magically fails after working for months.
Even if I empty the hash it will produce the same hash, but then setting the hash again produces this error.

https://github.com/feel-co/fp/commit/3719b042e3a58d1cb338eacc12d570b45fea408c is basically me `npm update`-ing and then committing the lockfile, which _does_ somehow work, but that's obviously a terrible solution to use in nixpkgs. OTOH randomly pinning to a magic version of nodejs is not a real solution either.
