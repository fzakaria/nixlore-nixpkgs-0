From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/80] staging-next-25.05 iteration 4 - 2025-09-11
Date: Fri, 19 Sep 2025 07:12:40 +0000
Message-ID: <442130.c3310940971@nixpkgs.nixlore.dev>
In-Reply-To: <442130@nixpkgs.nixlore.dev>
References: <442130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442130#issuecomment-3310940971
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  `qtcreator` is failing now,`qtcreator` 现在失败了，
>   presumably because of qt bump 大概是因为 QT 颠簸[d5db150](https://github.com/NixOS/nixpkgs/commit/d5db150f3a67bb3d4e86a845395ce9cf6525ea50)
>   [hydra.nixos.org/build/307608520/nixlog/4/tail](https://hydra.nixos.org/build/307608520/nixlog/4/tail)
>   maintainer:   保持：@wineee

Qt Creator can be compiled on 25.11; since Qt will be backported, I will also make sure to backport Qt Creator in the future.
https://github.com/NixOS/nixpkgs/pull/444242
