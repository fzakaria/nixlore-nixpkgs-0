From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: split into two outputs (bin/lib)
Date: Thu, 19 Mar 2026 10:21:35 +0000
Message-ID: <500843.c4089118394@nixpkgs.nixlore.dev>
In-Reply-To: <500843@nixpkgs.nixlore.dev>
References: <500843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500843#issuecomment-4089118394
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ du -sh /nix/store/fr440vraq5v5wjpnb0psbljsp3vpqix7-ocaml5.4.0-nixtamal-1.1.4-bin
16M     /nix/store/fr440vraq5v5wjpnb0psbljsp3vpqix7-ocaml5.4.0-nixtamal-1.1.4-bin
$ du -sh /nix/store/hj5ig8ik55hqdbzcqkpps73i5yvrkgsf-ocaml5.4.0-nixtamal-1.1.4-lib
13M     /nix/store/hj5ig8ik55hqdbzcqkpps73i5yvrkgsf-ocaml5.4.0-nixtamal-1.1.4-lib

cd $(mktemp -d)
$ /nix/store/fr440vraq5v5wjpnb0psbljsp3vpqix7-ocaml5.4.0-nixtamal-1.1.4-bin/bin/nixtamal set-up
┏┓╻+╻ ╱┏┳┓┏┓┏┳┓┏┓╻
┃┃┃┃┗━┓╹┃╹┣┫┃┃┃┣┫┃
╹┗┛╹╱ ╹ ╹ ╹╹╹ ╹╹╹┗┛

Fetching fresh value for 「nixpkgs」 …
Prefetching input 「nixpkgs」 … (this may take a while)
Prefetched 「nixpkgs」.
Making manifest file @ version:1.0.0
```
