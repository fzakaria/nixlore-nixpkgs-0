From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonplus: 0.5.8 -> 0.5.9
Date: Mon, 14 Jul 2025 14:41:46 +0000
Message-ID: <425112.c3069867533@nixpkgs.nixlore.dev>
In-Reply-To: <425112@nixpkgs.nixlore.dev>
References: <425112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425112#issuecomment-3069867533
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also fixed `meta.mainProgram` as the binary name changed in #419362
> 
> Thanks. I wonder whether a passthru version test would have caught that - does that use `meta.mainProgram` by default?

Funny you should ask (as in, good timing^^), https://github.com/NixOS/nixpkgs/pull/412768 landed in master yesterday :D
