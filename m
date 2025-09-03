From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_rebuild-ng:_can=E2=80=99t_rebuild_with_--target-host_on_Mac?= =?utf-8?q?OS?=
Date: Wed, 03 Sep 2025 19:21:56 +0000
Message-ID: <439945.c3250485312@nixpkgs.nixlore.dev>
In-Reply-To: <439945@nixpkgs.nixlore.dev>
References: <439945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439945#issuecomment-3250485312
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run with `nix run nixpkgs#nixos-rebuild-ng` instead otherwise you will get `nixos-rebuild` legacy (the fact that it is loading `nixos-rebuild-ng` eventually is probably because of re-exec, but I think that ends up being the issue).
