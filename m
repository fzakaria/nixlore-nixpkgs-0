From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_rebuild-ng:_can=E2=80=99t_rebuild_with_--target-host_on_Mac?= =?utf-8?q?OS?=
Date: Mon, 22 Dec 2025 10:23:21 +0000
Message-ID: <439945.c3681419595@nixpkgs.nixlore.dev>
In-Reply-To: <439945@nixpkgs.nixlore.dev>
References: <439945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439945#issuecomment-3681419595
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the workaround of running nixos-rebuild with `--fast`, documented at: https://wiki.nixos.org/wiki/Nixos-rebuild

> **Deploying on a different architecture**
> 
> There is currently a regression within nixos-rebuild that causes the local nixos-rebuild to invoke the binaries for the target architecture on the local system. This will naturally fail, throwing an "Exec format error". This can be bypassed by running nixos-rebuild with the --fast flag.
