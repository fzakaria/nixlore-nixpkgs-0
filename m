From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Mon, 15 Sep 2025 14:22:35 +0000
Message-ID: <442224.c3292441642@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#issuecomment-3292441642
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails, however, there exists _sysconfigdata.py
```
ls -al /nix/store/qw8wpskm31mmw2i66wig2h3s2fvqqj6g-pypy3.11-7.3.19/lib/pypy3.11/_sysconfigdata.py    
lrwxrwxrwx 3 root root 32 Jan  1  1970 /nix/store/qw8wpskm31mmw2i66wig2h3s2fvqqj6g-pypy3.11-7.3.19/lib/pypy3.11/_sysconfigdata.py -> ../../lib_pypy/_sysconfigdata.py
```
