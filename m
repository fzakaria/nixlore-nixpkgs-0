From: "nyankittone" <nyankittone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclang: Nix commands seem to completely hang when copying path '/nix/store/...-clang-19.1.7-lib'
Date: Wed, 27 Aug 2025 16:28:02 +0000
Message-ID: <437522.c3228912732@nixpkgs.nixlore.dev>
In-Reply-To: <437522@nixpkgs.nixlore.dev>
References: <437522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437522#issuecomment-3228912732
X-GitHub-Login: nyankittone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't repro, maybe you have a connection issue?
> 
> ```
> $ nix-store --realise /nix/store/nh4ir1ylpnirrvp5jqddf4p072c7kf02-clang-19.1.7-lib
> warning: you did not specify '--add-root'; the result might be removed by the garbage collector
> /nix/store/nh4ir1ylpnirrvp5jqddf4p072c7kf02-clang-19.1.7-lib
> 
> $ ls /nix/store/nh4ir1ylpnirrvp5jqddf4p072c7kf02-clang-19.1.7-lib
> lib  libexec
> ```


I'm away from my PC right now, so I can't test if there's a connection problem. Though I'm unsure how it'd be caused by that since everything else other than this one path seems to copy fine?
