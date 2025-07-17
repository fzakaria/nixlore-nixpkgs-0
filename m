From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Thu, 17 Jul 2025 23:34:39 +0000
Message-ID: <425977.c3085835409@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3085835409
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ./ld-linux-x86-64.so.2

so with

#!/usr/bin/env bash
LD_LIBRARY_PATH=.
./ld-linux-x86-64.so.2 ./program -arg1

It will work correctly? Would be lovable!
