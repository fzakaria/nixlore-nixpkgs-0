From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNimPackage: enable structuredAttrs by default
Date: Mon, 22 Jun 2026 19:39:08 +0000
Message-ID: <534352.c4772300364@nixpkgs.nixlore.dev>
In-Reply-To: <534352@nixpkgs.nixlore.dev>
References: <534352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534352#issuecomment-4772300364
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534352`
Commit: `3fda0e37872c6ace46600373c94a774b51229ede`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- auto-editor

  :white_check_mark: 23 packages built:

- balls
- base45
- c2nim
- emocli
- hottext
- min
- mosdepth
- nim-atlas
- nimble
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nph
- nrpl
- promexplorer
- snekim
- swaycwd
- taskopen
- tridactyl-native
- ttop

---

auto-editor
<pre>CC: @m..@s..@s..@snix@sstore@sf2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source@snimcrypto@scpufeatures.nim
CC: @m..@s..@s..@snix@sstore@sf2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source@snimcrypto@ssha2@ssha2_common.nim
CC: @m..@s..@s..@snix@sstore@sf2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source@snimcrypto@ssha2@ssha2_ref.nim
CC: @m..@s..@s..@snix@sstore@sf2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source@snimcrypto@ssha2@ssha2_avx.nim
CC: @m..@s..@s..@snix@sstore@sf2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source@snimcrypto@ssha2@ssha2_avx2.nim
CC: @m..@s..@s..@snix@sstore@sf2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source@snimcrypto@ssha2@ssha2_sha.nim
CC: @m..@s..@s..@snix@sstore@sf2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source@snimcrypto@ssha2@ssha2.nim
CC: @mvendor@slibp2p@sed25519.nim
CC: @mmain.nim
Hint:  [Link]
Hint: mm: orc; threads: on; opt: speed; options: -d:release
134952 lines; 38.041s; 342.879MiB peakmem; proj: src/main; out: /nix/store/c2sd92zvp6fmblq0mga91g9wnywp0qnf-auto-editor-30.4.0/bin/main [SuccessX]
buildPhase completed in 41 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Hint: used config file &#x27;/nix/store/639yg7493ilm7lz05pvrlk8cf19sahfd-x86_64-unknown-linux-gnu-nim-wrapper-2.2.4/etc/nim/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/nix/store/639yg7493ilm7lz05pvrlk8cf19sahfd-x86_64-unknown-linux-gnu-nim-wrapper-2.2.4/etc/nim/config.nims&#x27; [Conf]
Hint: used config file &#x27;/nix/store/m7j2ngl2bsb7spldj3vbxfivfbk14yfl-source/config.nims&#x27; [Conf]
........................................................................................................................................................................
/nix/store/m7j2ngl2bsb7spldj3vbxfivfbk14yfl-source/src/cache.nim(6, 17) Error: cannot open file: nimcrypto/sha</pre>
