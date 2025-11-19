From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobsql: 0.9.0 -> 0.10.0
Date: Wed, 19 Nov 2025 21:40:31 +0000
Message-ID: <463297.c3554740417@nixpkgs.nixlore.dev>
In-Reply-To: <463297@nixpkgs.nixlore.dev>
References: <463297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463297#issuecomment-3554740417
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463297`
Commit: [`d2307c46e0b8cb2a8286c79d58102d71458c836f`](https://github.com/NixOS/nixpkgs/commit/d2307c46e0b8cb2a8286c79d58102d71458c836f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2307c46e0b8cb2a8286c79d58102d71458c836f..pull/463297/head))
Merge: [`bcf0698933027fc886cbcbc7ba8c238885790caf`](https://github.com/NixOS/nixpkgs/commit/bcf0698933027fc886cbcbc7ba8c238885790caf)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/19517077545

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mobsql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mobsql

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mobsql

---

Error logs: `x86_64-darwin`

mobsql
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/l035bx0yzzqc77i4y2fc3vp1y41fg68d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
# command-line-arguments
/nix/store/w7nnzc7a6r1s3pg6lmiqwcsabrj17q08-go-1.25.3/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
/nix/store/byd2xnp55dlbhq1n4kkzhb4amplns3ic-clang-wrapper-21.1.2/bin/clang -arch x86_64 -m64 -Wl,-headerpad,1144 -o $WORK/b001/exe/a.out /nix/build/nix-7648-249198304/go-link-3397865647/go.o /nix/build/nix-7648-249198304/go-link-3397865647/000000.o /nix/build/nix-7648-249198304/go-link-3397865647/000001.o /nix/build/nix-7648-249198304/go-link-3397865647/000002.o /nix/build/nix-7648-249198304/go-link-3397865647/000003.o /nix/build/nix-7648-249198304/go-link-3397865647/000004.o /nix/build/nix-7648-249198304/go-link-3397865647/000005.o /nix/build/nix-7648-249198304/go-link-3397865647/000006.o /nix/build/nix-7648-249198304/go-link-3397865647/000007.o /nix/build/nix-7648-249198304/go-link-3397865647/000008.o /nix/build/nix-7648-249198304/go-link-3397865647/000009.o /nix/build/nix-7648-249198304/go-link-3397865647/000010.o /nix/build/nix-7648-249198304/go-link-3397865647/000011.o /nix/build/nix-7648-249198304/go-link-3397865647/000012.o /nix/build/nix-7648-249198304/go-link-3397865647/000013.o /nix/build/nix-7648-249198304/go-link-3397865647/000014.o /nix/build/nix-7648-249198304/go-link-3397865647/000015.o /nix/build/nix-7648-249198304/go-link-3397865647/000016.o /nix/build/nix-7648-249198304/go-link-3397865647/000017.o /nix/build/nix-7648-249198304/go-link-3397865647/000018.o /nix/build/nix-7648-249198304/go-link-3397865647/000019.o /nix/build/nix-7648-249198304/go-link-3397865647/000020.o /nix/build/nix-7648-249198304/go-link-3397865647/000021.o /nix/build/nix-7648-249198304/go-link-3397865647/000022.o /nix/build/nix-7648-249198304/go-link-3397865647/000023.o /nix/build/nix-7648-249198304/go-link-3397865647/000024.o /nix/build/nix-7648-249198304/go-link-3397865647/000025.o /nix/build/nix-7648-249198304/go-link-3397865647/000026.o /nix/build/nix-7648-249198304/go-link-3397865647/000027.o -lresolv -O2 -g -L/usr/local/opt/sqlite/lib -lsqlite3 -lm -O2 -g -Wl,--unresolved-symbols=ignore-in-object-files -O2 -g -lpthread -framework CoreFoundation -framework Security
ld: unknown option: --unresolved-symbols=ignore-in-object-files
clang: error: linker command failed with exit code 1 (use -v to see invocation)
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mobsql

---

Error logs: `aarch64-darwin`

mobsql
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/l035bx0yzzqc77i4y2fc3vp1y41fg68d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
# command-line-arguments
/nix/store/pkb0xf89mjr3j7b8lvz0vsm4c44vckyh-go-1.25.3/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/clang -arch arm64 -Wl,-headerpad,1144 -o $WORK/b001/exe/a.out /nix/build/nix-5330-3088379211/go-link-2820578242/go.o /nix/build/nix-5330-3088379211/go-link-2820578242/000000.o /nix/build/nix-5330-3088379211/go-link-2820578242/000001.o /nix/build/nix-5330-3088379211/go-link-2820578242/000002.o /nix/build/nix-5330-3088379211/go-link-2820578242/000003.o /nix/build/nix-5330-3088379211/go-link-2820578242/000004.o /nix/build/nix-5330-3088379211/go-link-2820578242/000005.o /nix/build/nix-5330-3088379211/go-link-2820578242/000006.o /nix/build/nix-5330-3088379211/go-link-2820578242/000007.o /nix/build/nix-5330-3088379211/go-link-2820578242/000008.o /nix/build/nix-5330-3088379211/go-link-2820578242/000009.o /nix/build/nix-5330-3088379211/go-link-2820578242/000010.o /nix/build/nix-5330-3088379211/go-link-2820578242/000011.o /nix/build/nix-5330-3088379211/go-link-2820578242/000012.o /nix/build/nix-5330-3088379211/go-link-2820578242/000013.o /nix/build/nix-5330-3088379211/go-link-2820578242/000014.o /nix/build/nix-5330-3088379211/go-link-2820578242/000015.o /nix/build/nix-5330-3088379211/go-link-2820578242/000016.o /nix/build/nix-5330-3088379211/go-link-2820578242/000017.o /nix/build/nix-5330-3088379211/go-link-2820578242/000018.o /nix/build/nix-5330-3088379211/go-link-2820578242/000019.o /nix/build/nix-5330-3088379211/go-link-2820578242/000020.o /nix/build/nix-5330-3088379211/go-link-2820578242/000021.o /nix/build/nix-5330-3088379211/go-link-2820578242/000022.o /nix/build/nix-5330-3088379211/go-link-2820578242/000023.o /nix/build/nix-5330-3088379211/go-link-2820578242/000024.o /nix/build/nix-5330-3088379211/go-link-2820578242/000025.o /nix/build/nix-5330-3088379211/go-link-2820578242/000026.o /nix/build/nix-5330-3088379211/go-link-2820578242/000027.o -lresolv -O2 -g -L/opt/homebrew/opt/sqlite/lib -lsqlite3 -lm -O2 -g -Wl,--unresolved-symbols=ignore-in-object-files -O2 -g -framework CoreFoundation -framework CoreFoundation -framework Security
ld: unknown option: --unresolved-symbols=ignore-in-object-files
clang: error: linker command failed with exit code 1 (use -v to see invocation)
</pre>
