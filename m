From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsync: split dev, lib & man outputs
Date: Wed, 21 Jan 2026 18:29:48 +0000
Message-ID: <482318.c3780420910@nixpkgs.nixlore.dev>
In-Reply-To: <482318@nixpkgs.nixlore.dev>
References: <482318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482318#issuecomment-3780420910
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482318`
Commit: [`35a0609976988e492dc06c62dd1fa2be97ff615e`](https://github.com/NixOS/nixpkgs/commit/35a0609976988e492dc06c62dd1fa2be97ff615e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35a0609976988e492dc06c62dd1fa2be97ff615e..pull/482318/head))
Merge: [`aa8e1ceb6da1f62128976ec463fcc6957424bbce`](https://github.com/NixOS/nixpkgs/commit/aa8e1ceb6da1f62128976ec463fcc6957424bbce)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21216069486

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- btar
- burp
- dar
- dar.dev
- deja-dup
- duplicity
- duplicity.dist
- duply
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- librsync
- librsync.dev
- librsync.lib
- librsync.man
- rdiff-backup
- rdiff-backup.dist

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- btar
- burp
- dar
- dar.dev
- deja-dup
- duplicity
- duplicity.dist
- duply
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- librsync
- librsync.dev
- librsync.lib
- librsync.man
- rdiff-backup
- rdiff-backup.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 17 packages failed to build:

- btar
- burp
- dar
- dar.dev
- duplicity
- duplicity.dist
- duply
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- librsync
- librsync.dev
- librsync.lib
- librsync.man
- rdiff-backup
- rdiff-backup.dist

---

Error logs: `x86_64-darwin`

librsync
<pre>-- Installing: /nix/store/21izyvbxcyajr2s4z9qn9qpvym714zly-librsync-2.3.4-lib/lib/librsync.2.dylib
-- Installing: /nix/store/21izyvbxcyajr2s4z9qn9qpvym714zly-librsync-2.3.4-lib/lib/librsync.dylib
-- Installing: /nix/store/8rxqjg85pz5l76r4pcjhx03bymwws9bq-librsync-2.3.4/bin/rdiff
-- Installing: /nix/store/zhgc4k4wl6scx2nnlrklfffx21pjahgn-librsync-2.3.4-dev/include/librsync.h
-- Installing: /nix/store/zhgc4k4wl6scx2nnlrklfffx21pjahgn-librsync-2.3.4-dev/include/librsync_export.h
-- Installing: /nix/store/15gik4nvqc211y94v3g687cn9mcxkj84-librsync-2.3.4-man/share/man/man3/librsync.3
-- Installing: /nix/store/15gik4nvqc211y94v3g687cn9mcxkj84-librsync-2.3.4-man/share/man/man1/rdiff.1
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-3781-2262690965/ in /nix/store/8rxqjg85pz5l76r4pcjhx03bymwws9bq-librsync-2.3.4...
patching script interpreter paths in /nix/store/8rxqjg85pz5l76r4pcjhx03bymwws9bq-librsync-2.3.4
stripping (with command strip and flags -S) in  /nix/store/8rxqjg85pz5l76r4pcjhx03bymwws9bq-librsync-2.3.4/bin
checking for references to /nix/build/nix-3781-2262690965/ in /nix/store/zhgc4k4wl6scx2nnlrklfffx21pjahgn-librsync-2.3.4-dev...
patching script interpreter paths in /nix/store/zhgc4k4wl6scx2nnlrklfffx21pjahgn-librsync-2.3.4-dev
checking for references to /nix/build/nix-3781-2262690965/ in /nix/store/21izyvbxcyajr2s4z9qn9qpvym714zly-librsync-2.3.4-lib...
patching script interpreter paths in /nix/store/21izyvbxcyajr2s4z9qn9qpvym714zly-librsync-2.3.4-lib
stripping (with command strip and flags -S) in  /nix/store/21izyvbxcyajr2s4z9qn9qpvym714zly-librsync-2.3.4-lib/lib
checking for references to /nix/build/nix-3781-2262690965/ in /nix/store/15gik4nvqc211y94v3g687cn9mcxkj84-librsync-2.3.4-man...
gzipping man pages under /nix/store/15gik4nvqc211y94v3g687cn9mcxkj84-librsync-2.3.4-man/share/man/
patching script interpreter paths in /nix/store/15gik4nvqc211y94v3g687cn9mcxkj84-librsync-2.3.4-man</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 17 packages failed to build:

- btar
- burp
- dar
- dar.dev
- duplicity
- duplicity.dist
- duply
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- librsync
- librsync.dev
- librsync.lib
- librsync.man
- rdiff-backup
- rdiff-backup.dist

---

Error logs: `aarch64-darwin`

librsync
<pre>-- Installing: /nix/store/5mficz61xsf2bcpswsccq798gsmvb9fc-librsync-2.3.4-lib/lib/librsync.2.dylib
-- Installing: /nix/store/5mficz61xsf2bcpswsccq798gsmvb9fc-librsync-2.3.4-lib/lib/librsync.dylib
-- Installing: /nix/store/3z7fzjqxmisgpjsp4qfa0i6cxxmfid86-librsync-2.3.4/bin/rdiff
-- Installing: /nix/store/fw7j9wh7gkkk2hc505qcznwcx712xb56-librsync-2.3.4-dev/include/librsync.h
-- Installing: /nix/store/fw7j9wh7gkkk2hc505qcznwcx712xb56-librsync-2.3.4-dev/include/librsync_export.h
-- Installing: /nix/store/6kmnjbikw0q9y5gy183riwyhdr8k64xc-librsync-2.3.4-man/share/man/man3/librsync.3
-- Installing: /nix/store/6kmnjbikw0q9y5gy183riwyhdr8k64xc-librsync-2.3.4-man/share/man/man1/rdiff.1
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-5257-1043933636/ in /nix/store/3z7fzjqxmisgpjsp4qfa0i6cxxmfid86-librsync-2.3.4...
patching script interpreter paths in /nix/store/3z7fzjqxmisgpjsp4qfa0i6cxxmfid86-librsync-2.3.4
stripping (with command strip and flags -S) in  /nix/store/3z7fzjqxmisgpjsp4qfa0i6cxxmfid86-librsync-2.3.4/bin
checking for references to /nix/build/nix-5257-1043933636/ in /nix/store/fw7j9wh7gkkk2hc505qcznwcx712xb56-librsync-2.3.4-dev...
patching script interpreter paths in /nix/store/fw7j9wh7gkkk2hc505qcznwcx712xb56-librsync-2.3.4-dev
checking for references to /nix/build/nix-5257-1043933636/ in /nix/store/5mficz61xsf2bcpswsccq798gsmvb9fc-librsync-2.3.4-lib...
patching script interpreter paths in /nix/store/5mficz61xsf2bcpswsccq798gsmvb9fc-librsync-2.3.4-lib
stripping (with command strip and flags -S) in  /nix/store/5mficz61xsf2bcpswsccq798gsmvb9fc-librsync-2.3.4-lib/lib
checking for references to /nix/build/nix-5257-1043933636/ in /nix/store/6kmnjbikw0q9y5gy183riwyhdr8k64xc-librsync-2.3.4-man...
gzipping man pages under /nix/store/6kmnjbikw0q9y5gy183riwyhdr8k64xc-librsync-2.3.4-man/share/man/
patching script interpreter paths in /nix/store/6kmnjbikw0q9y5gy183riwyhdr8k64xc-librsync-2.3.4-man</pre>
