From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdl2-compat: pkg-config failures when including core and extra libraries
Date: Mon, 14 Jul 2025 21:37:19 +0000
Message-ID: <425109.c3071066489@nixpkgs.nixlore.dev>
In-Reply-To: <425109@nixpkgs.nixlore.dev>
References: <425109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425109#issuecomment-3071066489
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin 

> Static linking of libraries in top level packages is not really supported

This is for a personal learning project, so it won't be published at all. ~~The static linking doesn't affect this, so I will remove it from the example TOML.~~

~~The issue is specifically with pkg-config not finding (or silently failing when finding) the libraries, which is independent of whether pkg-config is used during buildtime or runtime (I assume).~~

I stand corrected, removing that does fix it. Why does it break though? I would think you should be able to statically compile if only for personal use?
