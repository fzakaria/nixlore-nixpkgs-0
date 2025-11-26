From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {grafana,yarn-berry_{3,4}-fetcher}: Fix cross
Date: Wed, 26 Nov 2025 00:15:09 +0000
Message-ID: <465092.rc2562074593@nixpkgs.nixlore.dev>
In-Reply-To: <465092.patch.756865d780f3@nixpkgs.nixlore.dev>
References: <465092@nixpkgs.nixlore.dev> <465092.patch.756865d780f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465092#discussion_r2562074593
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix

Fails with

```
grafana> go: downloading github.com/expr-lang/expr v1.17.6
grafana> # command-line-arguments
grafana> loadinternal: cannot find runtime/cgo
grafana> /nix/store/g496wfz39cc1k5dxlf3rl5pc5zv534pi-go-1.25.4/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
grafana> /nix/store/krpln5hrkz5l1r7b72az5v993lxww6p0-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/aarch64-unknown-linux-gnu-gcc -m64 -s -o $WORK/b001/exe/gen -rdynamic /build/go-link-507658645/go.o
grafana> aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
```
