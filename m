From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Fri, 22 May 2026 12:50:31 +0000
Message-ID: <514753.c4518789536@nixpkgs.nixlore.dev>
In-Reply-To: <514753@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#issuecomment-4518789536
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly for dedupe boilerplate around `jq` and `moreutils` across extensions.

> not many software packages use this behavior.

I guess there might be more packaged extension that requires configuring path of executable binaries, but nixpkgs not setting them so user have to switch to `vscode-fhs` or override extension package by themself.
