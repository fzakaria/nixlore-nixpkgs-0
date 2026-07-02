From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-argos: 1.17.0 -> 1.19.1
Date: Thu, 02 Jul 2026 17:38:42 +0000
Message-ID: <517272.c4868804775@nixpkgs.nixlore.dev>
In-Reply-To: <517272@nixpkgs.nixlore.dev>
References: <517272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517272#issuecomment-4868804775
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-ryantm I tried running the new version and it crashes, can you add the new dependency?
>
> ```
> $ argos 
> Traceback (most recent call last):
>   File "/nix/store/y5nywi7dzs8mybfq5jgic2rphgzj5m9i-mopidy-argos-1.19.1/bin/.argos-wrapped", line 51, in <module>
>     from argos.app import Application
>   File "/nix/store/y5nywi7dzs8mybfq5jgic2rphgzj5m9i-mopidy-argos-1.19.1/share/argos/argos/app.py", line 34, in <module>
>     from argos.utils import configure_logger
>   File "/nix/store/y5nywi7dzs8mybfq5jgic2rphgzj5m9i-mopidy-argos-1.19.1/share/argos/argos/utils.py", line 5, in <module>
>     import colorlog
> ModuleNotFoundError: No module named 'colorlog'
> ```
Sadly that's a bot (not an AI based smart one), you would have to open a new PR replacing this one.
