From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] nodejs_24: 24.20.0 -> 24.21.0
Date: Thu, 17 Sep 2026 09:08:09 +0000
Message-ID: <561438.c5711847718@nixpkgs.nixlore.dev>
In-Reply-To: <561438@nixpkgs.nixlore.dev>
References: <561438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561438#issuecomment-5711847718
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95: this broke `pkgsi686Linux.nodejs-slim` build.  Log e.g.:
https://hydra.nixos.org/build/345603463/step/29/log/tail

At a quick glance I found no mention on the internet or https://github.com/nodejs/node; nixpkgs `staging` is almost surely affected as well, but right now I'm finishing #563094
