From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sun, 10 Aug 2025 11:58:52 +0000
Message-ID: <432051.c3172576994@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172576994
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly what I had in mind. Though, I would perform some testing what really fixes the issue. Is everything necessary?
I mean is `autoPatchelfHook` + `stdenv` + `makeBinWrapper`, necessary? I would have thought either using `autoPatchelfHook`+ `stdenv.mkDerivation` or `makeBinWrapper` and defining `LD_LIBRARY_PATH` would suffice. Though, I'm not sure why that is necessary, and why it doesn't work using `stdenv.mkDerivation` alone.
