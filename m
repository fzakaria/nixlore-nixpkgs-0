From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix flake update` on system flake seems to break `nixos-rebuild` some times
Date: Fri, 18 Jul 2025 13:52:02 +0000
Message-ID: <426332.c3089552602@nixpkgs.nixlore.dev>
In-Reply-To: <426332@nixpkgs.nixlore.dev>
References: <426332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426332#issuecomment-3089552602
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tracker for that pr, for people who are not aware of the tracker
>
> \- _@ skoove at https://github.com/NixOS/nixpkgs/issues/425873#issuecomment-3083005814_

https://nixpk.gs/pr-tracker.html?pr=425196

----

[_]: https://github.com/NixOS/nixpkgs/issues?q=dvdauthor%20label%3A%220.kind%3A%20build%20failure%22

| date  | fail commit  | issue  | pr :
 ?(fixing commit)  | error details
(name-version: `error`)  | pkg trace
 (till sys-path etc.)
| ---  | ---  | ---  | ---  | ---  | ---
| 2025
-07-19  | https://github.com/NixOS/nixpkgs/commit/6e987485eb2c77e5dcc5af4e3c70843711ef9251  | https://github.com/NixOS/nixpkgs/issues/425914  | https://github.com/NixOS/nixpkgs/pull/426025 : https://github.com/NixOS/nixpkgs/commit/3b4d86b73b1db51be9217e473926531f115a9f99 https://github.com/NixOS/nixpkgs/commit/dc9637876d0dcc8c9e5e22986b857632effeb727  | caribou-0.4.21: `configure:16537: error: possibly undefined macro: AM_NLS`  | caribou-0.4.21
 <- cinnamon-common-6.4.7
 <- cinnamon-gsettings-overrides
 <- dbus-1
 <- desktops
| 2025
-07-15  | https://github.com/NixOS/nixpkgs/commit/62e0f05ede1da0d54515d4ea8ce9c733f12d9f08  | https://github.com/NixOS/nixpkgs/issues/426212  | https://github.com/NixOS/nixpkgs/pull/425196 : https://github.com/NixOS/nixpkgs/commit/11eb3756fe46e08e9ff95079b4036ccb3904085c  | dvdauthor-0.7.2: `configure.ac:137: error: possibly undefined macro: AM_ICONV`  | dvdauthor-0.7.2
 <- brasero-3.12.3
 <- brasero-3.12.3
 <- pix-3.4.5
| 2025
-06-21  | https://github.com/NixOS/nixpkgs/commit/08f22084e6085d19bcfb4be30d1ca76ecb96fe54  | ? likely https://github.com/NixOS/nixpkgs/issues/418548   | ? likely https://github.com/NixOS/nixpkgs/pull/418561 : https://github.com/NixOS/nixpkgs/commit/cd4ebf181b8930d08f68a4ae9d60d3f9057d6141  https://github.com/NixOS/nixpkgs/commit/4206c4cb56751df534751b058295ea61357bbbaa  | Not Available  | Not Available
