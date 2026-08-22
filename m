From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redisinsight: electron_41 -> electron_43; redisinsight: 3.6.0 -> 3.8.0
Date: Sat, 22 Aug 2026 20:27:18 +0000
Message-ID: <555140.c5382435670@nixpkgs.nixlore.dev>
In-Reply-To: <555140@nixpkgs.nixlore.dev>
References: <555140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555140#issuecomment-5382435670
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it doesn't really make sense to upgrade to `electron_43` since version `3.8.0` still expects `electron_41` upstream.

I see in `package.json`, `electron` dependency is defined as `^43.4.0`

https://github.com/redis/RedisInsight/blob/602971420b4130182e44dd11efbf9e8bd03ec995/package.json#L188
