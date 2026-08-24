From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefetch-npm-deps: allow multiple lockfiles cached to a single cache
Date: Mon, 24 Aug 2026 12:57:51 +0000
Message-ID: <471535.c5395514622@nixpkgs.nixlore.dev>
In-Reply-To: <471535@nixpkgs.nixlore.dev>
References: <471535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471535#issuecomment-5395514622
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue that needs to be resolved: prefetch-npm-deps puts a copy of the lockfile into the cache.

I'm thinking we might want to pass a relative path of the lockfile for prefetch and the also for the npm config hook. this could integrate nicely with an `extraLockfiles` option, I think ...
