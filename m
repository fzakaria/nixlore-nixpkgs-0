From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault when opening file
Date: Fri, 15 Aug 2025 23:30:34 +0000
Message-ID: <429237.c3192997199@nixpkgs.nixlore.dev>
In-Reply-To: <429237@nixpkgs.nixlore.dev>
References: <429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429237#issuecomment-3192997199
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is, coin3d is trying to use GLX on wayland, which for obvious reasons wouldn't work, and this variable (`COIN_EGL`) can override this behavior.
