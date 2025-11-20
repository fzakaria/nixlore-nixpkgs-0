From: "jimklimov" <jimklimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Thu, 20 Nov 2025 17:13:17 +0000
Message-ID: <460445.c3559163011@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3559163011
X-GitHub-Login: jimklimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotta note here that at build time NUT "hard-codes" the default user for daemons. It can be overridden via config file and CLI options.

In this regard, `udev.rules` are a config file too... I am not sure if they have variables to easily change lots of entries. Note there may be a similar concern about serial ports BTW. That would depend on which one an UPS is connected to.

Changes must be applied holistically, that's all.
