From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: 3.5.0 -> 3.6.0
Date: Sun, 26 Jul 2026 21:47:58 +0000
Message-ID: <538506.c5085550287@nixpkgs.nixlore.dev>
In-Reply-To: <538506@nixpkgs.nixlore.dev>
References: <538506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538506#issuecomment-5085550287
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, now that I think about it, I believe this just means FLINT got faster, right? Indeed, the comment right above the test says:
```
            sage: R.<x,y,z> = QQ[]
            sage: n = 11  # chosen so that the computation takes > 1 second but not excessively long.
            ....: # when Singular improves the algorithm or hardware gets faster, increase n.
```
Seems like this big improvement was made in flintlib/flint#2698.
