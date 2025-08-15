From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault when opening file
Date: Fri, 15 Aug 2025 23:28:06 +0000
Message-ID: <429237.c3192994434@nixpkgs.nixlore.dev>
In-Reply-To: <429237@nixpkgs.nixlore.dev>
References: <429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429237#issuecomment-3192994434
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok after digging into the code, I found another, much more proper workaround: `export COIN_EGL=1`
