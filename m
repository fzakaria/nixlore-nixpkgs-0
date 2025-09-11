From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: switch from qt5 to qt6
Date: Thu, 11 Sep 2025 16:24:19 +0000
Message-ID: <442070.c3281730274@nixpkgs.nixlore.dev>
In-Reply-To: <442070@nixpkgs.nixlore.dev>
References: <442070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442070#issuecomment-3281730274
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Segfaults on trying to add an SSO account.
> 
> ```
> Thread 1 ".seafile-applet" hit Breakpoint 1.12, QMessageLogger::fatal (this=this@entry=0x7ffffffec9f0, 
>     msg=msg@entry=0x7fffe5d1f0c8 "Cannot mix incompatible Qt library (%d.%d.%d) with this library (%d.%d.%d)")
>     at /build/qtbase-everywhere-src-6.9.2/src/corelib/global/qlogging.cpp:879
> ```
> 
> edit: backtrace at https://gist.github.com/melvyn2/152ea59cd32804f7a189699fff988d09

Will try updating nixos to see if that's why it's pulling in an old qtsvg
