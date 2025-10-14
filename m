From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.15.1 -> 0.15.2
Date: Tue, 14 Oct 2025 00:41:53 +0000
Message-ID: <451789.c3399547837@nixpkgs.nixlore.dev>
In-Reply-To: <451789@nixpkgs.nixlore.dev>
References: <451789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451789#issuecomment-3399547837
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451789`
Commit: `f42908626b072c703d36e408f5c3d887cc83b30f`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- zf
- zigfetch

  :white_check_mark: 15 packages built:

- cargo-zigbuild
- findup
- ncdu
- owi
- pkgsZig.stdenv
- river-classic
- river-classic.man
- river-ultitile
- rivercarro
- superhtml
- waylock
- zig (zig_0_15)
- zig.doc (zig_0_15.doc)
- zigStdenv
- zls (zls_0_15)

---

Error logs: `aarch64-linux`

zf
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/i48478y2qw3syrzrzsgv33hbn7mx2192-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j128 -Dcpu=baseline --release=safe
/nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/bin/zig build-exe -ODebug --dep DerivedCoreProperties.txt --dep GraphemeBreakProperty.txt --dep emoji-data.txt -Mroot=/build/tmp.4DMMR98QoI/p/zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9/codegen/gbp.zig -MDerivedCoreProperties.txt=/build/tmp.4DMMR98QoI/p/zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9/data/unicode/DerivedCoreProperties.txt -MGraphemeBreakProperty.txt=/build/tmp.4DMMR98QoI/p/zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9/data/unicode/auxiliary/GraphemeBreakProperty.txt -Memoji-data.txt=/build/tmp.4DMMR98QoI/p/zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9/data/unicode/emoji/emoji-data.txt --cache-dir .zig-cache --global-cache-dir /build/tmp.4DMMR98QoI --name gbp --zig-lib-dir /nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/lib/zig/ --listen=-
/nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/bin/zig build-exe -ODebug --dep DerivedEastAsianWidth.txt --dep DerivedGeneralCategory.txt --dep options -Mroot=/build/tmp.4DMMR98QoI/p/zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9/codegen/dwp.zig -MDerivedEastAsianWidth.txt=/build/tmp.4DMMR98QoI/p/zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9/data/unicode/extracted/DerivedEastAsianWidth.txt -MDerivedGeneralCategory.txt=/build/tmp.4DMMR98QoI/p/zg-0.15.1-oGqU3M0-tALZCy7boQS86znlBloyKx6--JriGlY0Paa9/data/unicode/extracted/DerivedGeneralCategory.txt -Moptions=.zig-cache/c/ace949a95c0cc8c22e34517e5070e228/options.zig --cache-dir .zig-cache --global-cache-dir /build/tmp.4DMMR98QoI --name dwp --zig-lib-dir /nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/lib/zig/ --listen=-
./.zig-cache/o/52bf6f813e210837b0ba6b17f3e6bf60/dwp /build/source/.zig-cache/o/c238d205223ea9418636637a6aacf9ac/dwp.bin.z
./.zig-cache/o/29c3f7fd5ebdd067a97ac3f7cc5ca408/gbp /build/source/.zig-cache/o/b8b6a4f5c780c59106ce867f25ba79a8/gbp.bin.z
/nix/store/yrqcrbwa19vbjhm7ml1nvs1rikq7ihn3-zig-hook/nix-support/setup-hook: line 11:    86 Killed                     TERM=dumb zig build &quot;${flagsArray[@]}&quot; --verbose</pre>

zigfetch
<pre>src/utils.zig:123:28: error: no field or member function named &#x27;read&#x27; in &#x27;fs.File.Reader&#x27;
    const read = try reader.read(file_buf);
                     ~~~~~~^~~~~
/nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/lib/zig/std/fs/File.zig:1117:20: note: struct declared here
pub const Reader = struct {
                   ^~~~~~
referenced by:
    readConfigFile: src/config.zig:80:43
    main: src/main.zig:22:43
    4 reference(s) hidden; use &#x27;-freference-trace=6&#x27; to see all references
error: the following command failed with 1 compilation errors:
/nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/bin/zig build-exe -lpci -OReleaseSafe -target native-native -mcpu baseline -Mroot=/build/source/src/main.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.ZIXiExLmxS --name zigfetch --zig-lib-dir /nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/lib/zig/ --listen=-

Build Summary: 0/3 steps succeeded; 1 failed
install transitive failure
+- install zigfetch transitive failure
   +- compile exe zigfetch ReleaseSafe native-native 1 errors

error: the following build command failed with exit code 1:
.zig-cache/o/a517d86a2bfd9cbbd4cd4f4568cba218/build /nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/bin/zig /nix/store/b68sydvzc954mc4yxj3jhb71vw835s02-zig-0.15.2/lib/zig /build/source .zig-cache /build/tmp.ZIXiExLmxS --seed 0x47d4cc82 -Zdff806b95c972c07 -j128 -Dcpu=baseline --release=safe --verbose</pre>
