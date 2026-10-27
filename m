From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcrum: reduce Qt dependencies
Date: Tue, 27 Oct 2026 16:51:15 +0000
Message-ID: <579670.c6448015788@nixpkgs.nixlore.dev>
In-Reply-To: <579670@nixpkgs.nixlore.dev>
References: <579670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579670#issuecomment-6448015788
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak  Now it builds fine (on x86_64) :)

```
[clauder@dev:~/nixpkgs]$ git fetch -q https://github.com/NixOS/nixpkgs pull/579670/head; git checkout -qf --detach FETCH_HEAD; git log -1 --oneline; nix-build -A fulcrum
cff7e231aa18 (HEAD) fulcrum: reduce Qt dependencies
/nix/store/lfligrnc87016pgn9yl4h5w8hdnhz1jp-fulcrum-2.1.4
```

```
$ Fulcrum --version
Fulcrum 2.1.4 (Release)
Protocol: version min: 1.4, version max: 1.6
compiled: gcc 16.2.0
jemalloc: unavailable
Qt: version 5.15.19
rocksdb: version 9.10.0-0
simdjson: version 0.6.0
ssl: OpenSSL 3.5.9 29 Sep 2026
zmq: libzmq version: 4.3.5, cppzmq version: 4.10.0
UPnP: unavailable
```
