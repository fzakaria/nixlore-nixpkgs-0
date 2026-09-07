From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redisinsight: electron_41 -> electron_43; redisinsight: 3.6.0 -> 3.8.0
Date: Mon, 07 Sep 2026 18:57:26 +0000
Message-ID: <555140.c5574656067@nixpkgs.nixlore.dev>
In-Reply-To: <555140@nixpkgs.nixlore.dev>
References: <555140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555140#issuecomment-5574656067
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response. Personally I'd target a commit like https://github.com/redis/RedisInsight/commit/6e72ea57b4d13049b3468d911396256086ef0947 since upstream already bumped it on `main`. A new release is probably not going to come in time so for the time being we could do something like `3.8.0-unstable-2026-??-??`. I tried updating to said commit but their messy multi lock file repo makes it a bit hard. The hooks we have in nixpkgs pretty much depend on just having one `package-lock.json`. If you have (or anyone else) have the time to figure out a working solution, that'd be great.
