From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdb: 0.75 -> 20251021, modernize
Date: Tue, 05 May 2026 00:52:56 +0000
Message-ID: <504781.c4375703342@nixpkgs.nixlore.dev>
In-Reply-To: <504781@nixpkgs.nixlore.dev>
References: <504781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504781#issuecomment-4375703342
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504781`
Commit: [`27bdbcbf949a51b314e8a7c90573d6deaf9db0c5`](https://github.com/NixOS/nixpkgs/commit/27bdbcbf949a51b314e8a7c90573d6deaf9db0c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27bdbcbf949a51b314e8a7c90573d6deaf9db0c5..pull/504781/head))
Merge: [`2dcf03e201e7fdb03a6c6403c0d59df24bcae949`](https://github.com/NixOS/nixpkgs/commit/2dcf03e201e7fdb03a6c6403c0d59df24bcae949)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25351796924

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504781-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l7rcz2cmqdk1n2ip01hkijfbwizikwq5-cdb-20251021 \
  /nix/store/6fmmp35566qs5cjz9lwfwwqshrhqkj0x-cdb-20251021-doc \
  /nix/store/s8r62nlzrx69phjn540pgqanjdwc8lyw-cdb-20251021-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504781-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h41cwgdf59g1aghhb8y43fmw293dwdi3-cdb-20251021 \
  /nix/store/44sj9xlwljq3jq6dqnxwh3gr7mm3y36m-cdb-20251021-doc \
  /nix/store/fkvad7amgr43szfhpr3j7f96m0d3bh55-cdb-20251021-man
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- cdb
- cdb.doc
- cdb.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- cdb
- cdb.doc
- cdb.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- cdb
- cdb.doc
- cdb.man

---

Error logs: `x86_64-darwin`

cdb
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/bash
( cat warn-auto.sh; \
echo &#x27;main=&quot;$1&quot;; shift&#x27;; \
echo exec &quot;`head -1 conf-ld`&quot; \
&#x27;-o &quot;$main&quot; &quot;$main&quot;.o ${1+&quot;$@&quot;}&#x27; \
) &gt; load
chmod 755 load
( cat warn-auto.sh; \
echo exec &quot;`head -1 conf-cc`&quot; &#x27;-c ${1+&quot;$@&quot;}&#x27; \
) &gt; compile
chmod 755 compile
./compile cdbget.c
./compile: line 3: exec: gcc: not found
make: *** [Makefile:156: cdbget.o] Error 127</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- cdb
- cdb.doc
- cdb.man

---

Error logs: `aarch64-darwin`

cdb
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash
( cat warn-auto.sh; \
echo &#x27;main=&quot;$1&quot;; shift&#x27;; \
echo exec &quot;`head -1 conf-ld`&quot; \
&#x27;-o &quot;$main&quot; &quot;$main&quot;.o ${1+&quot;$@&quot;}&#x27; \
) &gt; load
chmod 755 load
( cat warn-auto.sh; \
echo exec &quot;`head -1 conf-cc`&quot; &#x27;-c ${1+&quot;$@&quot;}&#x27; \
) &gt; compile
chmod 755 compile
./compile cdbget.c
./compile: line 3: exec: gcc: not found
make: *** [Makefile:156: cdbget.o] Error 127</pre>
