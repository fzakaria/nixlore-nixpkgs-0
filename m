From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/onlyoffice:_`services.onlyoffice.enableExampleServer`?= =?utf-8?q?_option_has_no_effect_=E2=80=93_example_server_missing?=
Date: Fri, 23 Jan 2026 11:20:21 +0000
Message-ID: <431301.c3789788812@nixpkgs.nixlore.dev>
In-Reply-To: <431301@nixpkgs.nixlore.dev>
References: <431301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431301#issuecomment-3789788812
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is that `/var/www/onlyoffice/documentserver-example/example` is an executable binary from the APT package, which built against Debian Squeeze.

This is no longer the case since #473316. I have not looked at the example server at all, so likely there are still things missing. Would you be interested in contributing?
