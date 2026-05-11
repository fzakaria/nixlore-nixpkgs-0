From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xit: init at 0-unstable-2026-10-03
Date: Mon, 11 May 2026 13:32:18 +0000
Message-ID: <517746.r4263825654@nixpkgs.nixlore.dev>
In-Reply-To: <517746@nixpkgs.nixlore.dev>
References: <517746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517746#pullrequestreview-4263825654
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It could be my internet connection, but I'm not able to build it on my system

EDIT: Hitting the same issue with [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517746`
Commit: `795806a795ecfcbeac1b4d0a38736565bbc1b88e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xit

---

Error logs: `x86_64-linux`

xit
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j12 --system /nix/store/73dzp9q3adavwbq5ni0j7l081qfh97n5-zig-packages -Dcpu=baseline --release=safe
/nix/store/5x5y75rc3l43ic0lwal6wzk7wi1ga3m1-zig-0.16.0/bin/zig build-exe -fllvm -OReleaseSafe -target native-native -mcpu baseline --dep xit -Mroot=/build/source/src/try.zig --dep xitdb --dep xitui -Mxit=/build/source/src/lib.zig -Mxitdb=/nix/store/73dzp9q3adavwbq5ni0j7l081qfh97n5-zig-packages/xitdb-0.0.0-EEFkxpHJBABxnXvbX5oyeUufyiwNgOwkH03bayvWeYxw/src/lib.zig -Mxitui=/nix/store/73dzp9q3adavwbq5ni0j7l081qfh97n5-zig-packages/xitui-0.0.0--YPVyKFCAQC-ZTc_P40Jf2TKz8J8m9k2vOA3VyNb_3dR/src/lib.zig --cache-dir .zig-cache --global-cache-dir /build/tmp.1Vns3F1HvA --name try --zig-lib-dir /nix/store/5x5y75rc3l43ic0lwal6wzk7wi1ga3m1-zig-0.16.0/lib/zig/ --listen=-
/nix/store/5x5y75rc3l43ic0lwal6wzk7wi1ga3m1-zig-0.16.0/bin/zig build-exe -fllvm -OReleaseSafe -target native-native -mcpu baseline --dep xitdb --dep xitui -Mroot=/build/source/src/main.zig -Mxitdb=/nix/store/73dzp9q3adavwbq5ni0j7l081qfh97n5-zig-packages/xitdb-0.0.0-EEFkxpHJBABxnXvbX5oyeUufyiwNgOwkH03bayvWeYxw/src/lib.zig -Mxitui=/nix/store/73dzp9q3adavwbq5ni0j7l081qfh97n5-zig-packages/xitui-0.0.0--YPVyKFCAQC-ZTc_P40Jf2TKz8J8m9k2vOA3VyNb_3dR/src/lib.zig --cache-dir .zig-cache --global-cache-dir /build/tmp.1Vns3F1HvA --name xit --zig-lib-dir /nix/store/5x5y75rc3l43ic0lwal6wzk7wi1ga3m1-zig-0.16.0/lib/zig/ --listen=-
install -C .zig-cache/o/5855e5c8e4b4e8a612ee1e4aa7fb8fff/xit /build/source/zig-out/bin/xit
install -C .zig-cache/o/96bd04557eacce122a11ad0eefa0b4e0/try /build/source/zig-out/bin/try
buildPhase completed in 1 minutes 25 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
zig check flags: -j12 -Dcpu=baseline --release=safe
/build/source/build.zig.zon:6:20: error: unable to discover remote git server capabilities: NameServerFailure
            .url = &quot;git+https://github.com/xit-vcs/xitdb#f86134242e4d265cddfb0dbebd4d2d6dd4967274&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/build.zig.zon:10:20: error: unable to discover remote git server capabilities: NameServerFailure
            .url = &quot;git+https://github.com/xit-vcs/xitui#e6f55bc562b0e5a095138744decab7f3e0959a82&quot;,
                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
</pre>
