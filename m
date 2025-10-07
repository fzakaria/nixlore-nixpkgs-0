From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-dump: init at 0-unstable-2019-11-03
Date: Tue, 07 Oct 2025 19:19:43 +0000
Message-ID: <449608.c3378377678@nixpkgs.nixlore.dev>
In-Reply-To: <449608@nixpkgs.nixlore.dev>
References: <449608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449608#issuecomment-3378377678
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449608`
Commit: [`0046e12928ac7200939d5d561e87718fdf63c057`](https://github.com/NixOS/nixpkgs/commit/0046e12928ac7200939d5d561e87718fdf63c057) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0046e12928ac7200939d5d561e87718fdf63c057..pull/449608/head))
Merge: [`653da2c640047372e37bced4a102cff4e163aaf3`](https://github.com/NixOS/nixpkgs/commit/653da2c640047372e37bced4a102cff4e163aaf3)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18323118003

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sony-dump

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sony-dump

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sony-dump

---

Error logs: `x86_64-darwin`

sony-dump
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/zzrmpvgf6g41j02raxmzs6x6qm9983lr-sony-dump
unpacking source archive /nix/store/4gixqm2sh5b1bvfk5c855fkzgclrgj17-zlib-1.2.11
source root is sony-dump
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/pmnaswbd08xp1jx99w4ffczdzq9rz7mm-0001-Fix-makefile.patch
patching file makefile
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash
gcc -Wall -O2 -Iinclude -Izlib-1.2.11 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE64_SOURCE=1 -static zlib-1.2.11/adler32.c zlib-1.2.11/crc32.c zlib-1.2.11/deflate.c zlib-1.2.11/infback.c zlib-1.2.11/inffast.c zlib-1.2.11/inflate.c zlib-1.2.11/inftrees.c zlib-1.2.11/trees.c zlib-1.2.11/zutil.c zlib-1.2.11/compress.c zlib-1.2.11/uncompr.c zlib-1.2.11/gzclose.c zlib-1.2.11/gzlib.c zlib-1.2.11/gzread.c zlib-1.2.11/gzwrite.c lz4.c unpackbootimg.c untar.c sony_dump.c -o sony_dump
/nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [makefile:28: default] Error 127</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sony-dump

---

Error logs: `aarch64-darwin`

sony-dump
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/zzrmpvgf6g41j02raxmzs6x6qm9983lr-sony-dump
unpacking source archive /nix/store/4gixqm2sh5b1bvfk5c855fkzgclrgj17-zlib-1.2.11
source root is sony-dump
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/pmnaswbd08xp1jx99w4ffczdzq9rz7mm-0001-Fix-makefile.patch
patching file makefile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
gcc -Wall -O2 -Iinclude -Izlib-1.2.11 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE64_SOURCE=1 -static zlib-1.2.11/adler32.c zlib-1.2.11/crc32.c zlib-1.2.11/deflate.c zlib-1.2.11/infback.c zlib-1.2.11/inffast.c zlib-1.2.11/inflate.c zlib-1.2.11/inftrees.c zlib-1.2.11/trees.c zlib-1.2.11/zutil.c zlib-1.2.11/compress.c zlib-1.2.11/uncompr.c zlib-1.2.11/gzclose.c zlib-1.2.11/gzlib.c zlib-1.2.11/gzread.c zlib-1.2.11/gzwrite.c lz4.c unpackbootimg.c untar.c sony_dump.c -o sony_dump
/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [makefile:28: default] Error 127</pre>
