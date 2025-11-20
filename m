From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Thu, 20 Nov 2025 17:56:56 +0000
Message-ID: <460445.c3559338706@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3559338706
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gotta note here that at build time NUT "hard-codes" the default user for daemons. It can be overridden via config file and CLI options.
> 
> In this regard, `udev.rules` are a config file too...
> 
> Changes must be applied holostically, that's all.

Ok, so if we/NixOS take control over the udev file (by generating something in the NUT NixOS module, taking the runtim user/group into account), then we can build NUT with any user ("root" or "nutmon"?) and things will be consistent at runtime?
