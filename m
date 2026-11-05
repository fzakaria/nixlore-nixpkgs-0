From: "Meo597" <Meo597@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Thu, 05 Nov 2026 19:18:24 +0000
Message-ID: <576986.c6667019086@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6667019086
X-GitHub-Login: Meo597
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with issues regarding this package, but regarding the geoip lite issue of xray-rules-dat, you can refer to the documentation in the xtls/xray-rules-dat repository.

In short, if you need IP databases for other countries or regions, you should not use v2ray-rules-dat, as it is completely inaccurate and relies on obsolete data from over a decade ago. It includes many countries and regions but is almost entirely non-functional. A successful launch is merely a psychological comfort; it is a mistake from start to finish. Therefore, we chose not to provide them in the geoip lite version of xray-rules-dat, allowing users to discover the inability to use them and switch to geoip-full.dat instead.
Most users do not need the full version, so Xray releases only integrate lite by default.
