From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmic: 3.6.3 -> 3.7.6
Date: Mon, 01 Jun 2026 00:16:40 +0000
Message-ID: <526547.c4588670567@nixpkgs.nixlore.dev>
In-Reply-To: <526547@nixpkgs.nixlore.dev>
References: <526547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526547#issuecomment-4588670567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526547`
Commit: `303cc4174c55aa454744cbef482a5a685b082aa4`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- gimp-with-plugins
- gimp2-with-plugins
- gimp2Plugins.gmic
- gimpPlugins.gmic
- librelane
- openroad

  :white_check_mark: 11 packages built:

- ansel
- cimg
- darktable
- gmic
- gmic-qt
- imgcat
- linuxdeploy
- linuxdeploy-plugin-qt
- phash
- photoprism
- photoview

---

openroad
<pre>copying path &#x27;/nix/store/6xff9brviihwzxy8fvx5crig8gkmfydn-or-tools-9.15&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/mq1s3n96svwlp9h8h8d4r9rbn4wd7hkb-yosys-0.62&#x27; from &#x27;https://cache.nixos.org&#x27;...
Using versionCheckHook
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/pi9m3br8ni97dfybd24lldfa185py07x-source
source root is source
Running phase: patchPhase
applying patch /nix/store/01bzq8c2aj0pql25f0vs1i9a0qln13aa-0e40b4f8a1c4b6af7225da31cd88a1d29d8a04a2.patch
can&#x27;t find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/src/sta/dcalc/test/cpp/TestDcalc.cc
|+++ b/src/sta/dcalc/test/cpp/TestDcalc.cc
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
3 out of 3 hunks ignored</pre>
