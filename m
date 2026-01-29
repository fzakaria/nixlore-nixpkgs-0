From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Thu, 29 Jan 2026 11:40:48 +0000
Message-ID: <484191.c3817126977@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3817126977
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I misunderstood you then. Just for my own curiosity, can you quickly summarize how the `.xkb.layout` option works without xkb? It was not immediately obvious to me by reading [xserver.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/xserver.nix?rgh-link-date=2026-01-29T11%3A35%3A43.000Z) and [kmscon.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/ttys/kmscon.nix?rgh-link-date=2026-01-29T11%3A35%3A43.000Z).

It is easier then that. The module you are using and complaining (righteously of course) is [`console.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/console.nix). It doesn't set any `services.xserver*enable` option to `true`, though it still reads several `services.xserver.xkb` options.
