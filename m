From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xit: init at 0-unstable-2026-10-03
Date: Thu, 04 Jun 2026 21:24:05 +0000
Message-ID: <517746.c4626211818@nixpkgs.nixlore.dev>
In-Reply-To: <517746@nixpkgs.nixlore.dev>
References: <517746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517746#issuecomment-4626211818
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still that build failure, something can't be fetched
I'm not familiar with zig builds, so can't really help

---

## `nixpkgs-review` result for [#517746](https://github.com/NixOS/nixpkgs/pull/517746)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517746`
Commit: [`51645ddd4e9dc10fd2eaa88bc8e31d3f0acc87dc`](https://github.com/NixOS/nixpkgs/commit/51645ddd4e9dc10fd2eaa88bc8e31d3f0acc87dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51645ddd4e9dc10fd2eaa88bc8e31d3f0acc87dc..pull/517746/head))
Merge: [`04ffa30514d67ffe6d14d93040e8dcc792517667`](https://github.com/NixOS/nixpkgs/commit/04ffa30514d67ffe6d14d93040e8dcc792517667)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/26980201202

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xit

---

xit
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j4 --system /nix/store/4shngii3kkd972z1yl4k0gdrx960j4aj-zig-packages -Dcpu=baseline --release=safe
/nix/store/n1hqsn4a4yfmipzyk2byavvx4ccx6ccr-zig-0.16.0/bin/zig build-exe -fllvm -OReleaseSafe -target native-native -mcpu baseline --dep xit -Mroot=/build/source/src/try.zig --dep xitdb --dep xitui -Mxit=/build/source/src/lib.zig -Mxitdb=/nix/store/4shngii3kkd972z1yl4k0gdrx960j4aj-zig-packages/xitdb-0.0.0-EEFkxpHJBABxnXvbX5oyeUufyiwNgOwkH03bayvWeYxw/src/lib.zig -Mxitui=/nix/store/4shngii3kkd972z1yl4k0gdrx960j4aj-zig-packages/xitui-0.0.0--YPVyO8JAgB3lnS1shoUi_Hf9QGZnNpAyx_XsjKvbdIQ/src/lib.zig --cache-dir .zig-cache --global-cache-dir /build/tmp.5FsaaLL13O --name try --zig-lib-dir /nix/store/n1hqsn4a4yfmipzyk2byavvx4ccx6ccr-zig-0.16.0/lib/zig/ --listen=-
/nix/store/n1hqsn4a4yfmipzyk2byavvx4ccx6ccr-zig-0.16.0/bin/zig build-exe -fllvm -OReleaseSafe -target native-native -mcpu baseline --dep xitdb --dep xitui -Mroot=/build/source/src/main.zig -Mxitdb=/nix/store/4shngii3kkd972z1yl4k0gdrx960j4aj-zig-packages/xitdb-0.0.0-EEFkxpHJBABxnXvbX5oyeUufyiwNgOwkH03bayvWeYxw/src/lib.zig -Mxitui=/nix/store/4shngii3kkd972z1yl4k0gdrx960j4aj-zig-packages/xitui-0.0.0--YPVyO8JAgB3lnS1shoUi_Hf9QGZnNpAyx_XsjKvbdIQ/src/lib.zig --cache-dir .zig-cache --global-cache-dir /build/tmp.5FsaaLL13O --name xit --zig-lib-dir /nix/store/n1hqsn4a4yfmipzyk2byavvx4ccx6ccr-zig-0.16.0/lib/zig/ --listen=-
install -C .zig-cache/o/65e70b0ee903df2fd2d175b95c0420e0/xit /build/source/zig-out/bin/xit
install -C .zig-cache/o/c4e83dfa31a4f177fcfd824d636229c5/try /build/source/zig-out/bin/try
buildPhase completed in 2 minutes 7 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
zig check flags: -j4 -Dcpu=baseline --release=safe
/build/source/build.zig.zon:6:20: error: unable to discover remote git server capabilities: NameServerFailure
            .url = &quot;git+https://github.com/xit-vcs/xitdb#f86134242e4d265cddfb0dbebd4d2d6dd4967274&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/build.zig.zon:10:20: error: unable to discover remote git server capabilities: NameServerFailure
            .url = &quot;git+https://github.com/xit-vcs/xitui#20fa0872e8d93549c4280d06f8c59b43df50b39d&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
</pre>
