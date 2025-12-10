From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: 0.17.0 -> 0.18.0
Date: Wed, 10 Dec 2025 09:49:56 +0000
Message-ID: <468739.c3636237918@nixpkgs.nixlore.dev>
In-Reply-To: <468739@nixpkgs.nixlore.dev>
References: <468739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468739#issuecomment-3636237918
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer the patch over RUST_FLAGS because it is more likely to reveal any changes to the .cargo/config which we would need to adapt to.
However, since the .cargo/config is not read, this is an ok solution.
