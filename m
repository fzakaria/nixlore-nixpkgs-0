From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 12:43:10 +0000
Message-ID: <425977.c3089367831@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3089367831
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #!/usr/bin/env bash
> dir="$(dirname "$0")"
> LD_LIBRARY_PATH="$(readlink -f "$dir")" "$dir"/ld-linux-x86-64.so.2 "$dir"/tor -f "$dir"/../torrc.txt

Closer to what I want here. If linebreak can break something, we should avoid it. I am checking it with a friend. Hard :(
