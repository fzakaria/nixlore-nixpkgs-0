From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.15.2 build no longer broken on x86_64-darwin
Date: Tue, 28 Oct 2025 13:28:01 +0000
Message-ID: <456453.c3456467268@nixpkgs.nixlore.dev>
In-Reply-To: <456453@nixpkgs.nixlore.dev>
References: <456453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456453#issuecomment-3456467268
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456453`
Commit: `8fe447f8cc38f1fd2b71182c12776391f2f7f69c`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- zf

  :white_check_mark: 9 packages built:

- cargo-zigbuild
- findup
- ncdu
- superhtml
- zig (zig_0_15)
- zig.doc (zig_0_15.doc)
- zigStdenv
- zigfetch
- zls (zls_0_15)

---

Error logs: `x86_64-darwin`

zf
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j16 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system /nix/store/42i7wqcisic7rbimixv7pyzsjspvh4j4-zf-cache-0.10.3-unstable-2025-10-14
/nix/store/hagmgn365vzc3qz6vil1q5xb6d8p99s5-zig-0.15.2/bin/zig build-exe -fllvm --dep config.zig --dep build_config --dep types.zig -Mroot=/nix/store/42i7wqcisic7rbimixv7pyzsjspvh4j4-zf-cache-0.10.3-unstable-2025-10-14/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/build/tables.zig --dep types.zig -Mconfig.zig=/nix/store/42i7wqcisic7rbimixv7pyzsjspvh4j4-zf-cache-0.10.3-unstable-2025-10-14/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/config.zig --dep types.zig --dep config.zig --dep types.x.zig --dep config.x.zig -Mbuild_config=.zig-cache/o/fd18b32249ff398bc4015853405e77cf/build_config2.zig --dep config.zig -Mtypes.zig=/nix/store/42i7wqcisic7rbimixv7pyzsjspvh4j4-zf-cache-0.10.3-unstable-2025-10-14/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/types.zig --dep config.x.zig -Mtypes.x.zig=/nix/store/42i7wqcisic7rbimixv7pyzsjspvh4j4-zf-cache-0.10.3-unstable-2025-10-14/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/x/types.x.zig --dep types.x.zig --dep types.zig --dep config.zig -Mconfig.x.zig=/nix/store/42i7wqcisic7rbimixv7pyzsjspvh4j4-zf-cache-0.10.3-unstable-2025-10-14/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM/src/x/config.x.zig --cache-dir .zig-cache --global-cache-dir /nix/var/nix/builds/nix-55749-3318265846/tmp.7E5Lr38Acw --name uucode_build_tables --zig-lib-dir /nix/store/hagmgn365vzc3qz6vil1q5xb6d8p99s5-zig-0.15.2/lib/zig/ --listen=-
cd /nix/store/42i7wqcisic7rbimixv7pyzsjspvh4j4-zf-cache-0.10.3-unstable-2025-10-14/uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM &amp;&amp; ./../../../var/nix/builds/nix-55749-3318265846/source/.zig-cache/o/d7dacadbd4ab45ff1b1c9cbc5a7c175c/uucode_build_tables /nix/var/nix/builds/nix-55749-3318265846/source/.zig-cache/o/500974e364e1c35b3cd657d2c527917e/tables.zig
install
+- install zf
   +- compile exe zf ReleaseFast native-native
      +- run exe uucode_build_tables (tables.zig) failure
error: failed to spawn and capture stdio from ./../../../var/nix/builds/nix-55749-3318265846/source/.zig-cache/o/d7dacadbd4ab45ff1b1c9cbc5a7c175c/uucode_build_tables: FileNotFound

Build Summary: 2/6 steps succeeded; 1 failed
install transitive failure
+- install zf transitive failure
   +- compile exe zf ReleaseFast native-native transitive failure
      +- run exe uucode_build_tables (tables.zig) failure

error: the following build command failed with exit code 1:
.zig-cache/o/b918a455a046f0418c20145282936adf/build /nix/store/hagmgn365vzc3qz6vil1q5xb6d8p99s5-zig-0.15.2/bin/zig /nix/store/hagmgn365vzc3qz6vil1q5xb6d8p99s5-zig-0.15.2/lib/zig /nix/var/nix/builds/nix-55749-3318265846/source .zig-cache /nix/var/nix/builds/nix-55749-3318265846/tmp.7E5Lr38Acw --seed 0x41a0e4f0 -Zc4fd94a736dd2f59 -j16 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system --verbose</pre>
