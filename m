From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python3Packages.{py-multiaddr: 0.0.10 -> 0.0.11;, py-cid:} fix build
Date: Sat, 14 Feb 2026 17:27:46 +0000
Message-ID: <490445.c3902209287@nixpkgs.nixlore.dev>
In-Reply-To: <490445@nixpkgs.nixlore.dev>
References: <490445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490445#issuecomment-3902209287
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490445`
Commit: [`110ca1cfd96f58cf746403915b503e70da00b496`](https://github.com/NixOS/nixpkgs/commit/110ca1cfd96f58cf746403915b503e70da00b496) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/110ca1cfd96f58cf746403915b503e70da00b496..pull/490445/head))
Merge: [`cc6643a08646d0de892fa40707c8c6d19109a2d4`](https://github.com/NixOS/nixpkgs/commit/cc6643a08646d0de892fa40707c8c6d19109a2d4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22021281211

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490445-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3kd1ifbpfqy3gzaq1gh34xjsi9qgakx3-python3.13-py-cid-0.4.0 \
  /nix/store/aylcmw6wmm2vaw4n8fpc092zzgpbn0n9-python3.13-py-cid-0.4.0-dist \
  /nix/store/zln6zvwj6kvrlirphdjmzp733rxjha2n-python3.13-pytest-cid-1.1.2 \
  /nix/store/znd6jsiya9l37w12kvln652z2mnjmxc9-python3.13-pytest-cid-1.1.2-dist \
  /nix/store/as10nzz0mvpghjz281ydp501mmwy0m7c-python3.14-py-cid-0.4.0 \
  /nix/store/2fk8d08jj5j7rbv36zj6i2h5p4jxpsjl-python3.14-py-cid-0.4.0-dist \
  /nix/store/hak4kwx3dr3qckp1agb6y7qwilqvy8ln-python3.14-pytest-cid-1.1.2 \
  /nix/store/wyynlzqqglbysbbrwpn3333hdinajaq2-python3.14-pytest-cid-1.1.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490445-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kgzl6912s9bc8x1x3wz3na9fzc4zagf3-python3.13-py-cid-0.4.0 \
  /nix/store/zvsy5nravx8bhmw3rz3j5lh8ipmczxsz-python3.13-py-cid-0.4.0-dist \
  /nix/store/v2dhyw7lf7ysgpb4sma0d4vjx7vbd5vf-python3.13-pytest-cid-1.1.2 \
  /nix/store/jnl829ffd44g5kkh954wxyiaxbcq8vpv-python3.13-pytest-cid-1.1.2-dist \
  /nix/store/skhz4i736zxayxszg8ylhdwczsj4a100-python3.14-py-cid-0.4.0 \
  /nix/store/vshwxb7pb6m5lk9hmlapdcgr1b0baxn9-python3.14-py-cid-0.4.0-dist \
  /nix/store/30yv9gvvc6jyfzzv0p9vliwi4qlrv2kv-python3.14-pytest-cid-1.1.2 \
  /nix/store/wziwpax7b77kraj54agk927xdn0n1xjc-python3.14-pytest-cid-1.1.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490445-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0n68d7h9gqmmlzmfrahp5jfwfw96v26b-python3.13-py-cid-0.4.0 \
  /nix/store/m12ck09lya4r97gzk1wnvqhpjqxj6751-python3.13-py-cid-0.4.0-dist \
  /nix/store/762nhm7wrvid67fdxpwn25caar72hsxf-python3.13-pytest-cid-1.1.2 \
  /nix/store/4s7hazmm0ippcwdd265gid0q0979nj00-python3.13-pytest-cid-1.1.2-dist \
  /nix/store/4j0qf2khknkb4jpfsx27hzhxicqdb50x-python3.14-py-cid-0.4.0 \
  /nix/store/6094psmzpvlb2iv7bkq0glfwqq1xs6wi-python3.14-py-cid-0.4.0-dist \
  /nix/store/9sxshcbc3hi6709jb0b5dnsx937v0980-python3.14-pytest-cid-1.1.2 \
  /nix/store/h51jdldcc5rzckkdkvkrxlhdhjbv5v2h-python3.14-pytest-cid-1.1.2-dist
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python314Packages.ipfshttpclient
- python314Packages.ipfshttpclient.dist
- python314Packages.py-multiaddr
- python314Packages.py-multiaddr.dist

  :white_check_mark: 8 packages built:

- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist
- python314Packages.py-cid
- python314Packages.py-cid.dist
- python314Packages.pytest-cid
- python314Packages.pytest-cid.dist

---

Error logs: `x86_64-linux`

python313Packages.py-multiaddr
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6005mm7bwwc1hz4rr0q0xzmx0r8paqgi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substitute(): ERROR: file &#x27;setup.py&#x27; does not exist</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python314Packages.ipfshttpclient
- python314Packages.ipfshttpclient.dist
- python314Packages.py-multiaddr
- python314Packages.py-multiaddr.dist

  :white_check_mark: 8 packages built:

- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist
- python314Packages.py-cid
- python314Packages.py-cid.dist
- python314Packages.pytest-cid
- python314Packages.pytest-cid.dist

---

Error logs: `aarch64-linux`

python313Packages.py-multiaddr
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6005mm7bwwc1hz4rr0q0xzmx0r8paqgi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substitute(): ERROR: file &#x27;setup.py&#x27; does not exist</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python314Packages.ipfshttpclient
- python314Packages.ipfshttpclient.dist
- python314Packages.py-multiaddr
- python314Packages.py-multiaddr.dist

  :white_check_mark: 8 packages built:

- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist
- python314Packages.py-cid
- python314Packages.py-cid.dist
- python314Packages.pytest-cid
- python314Packages.pytest-cid.dist

---

Error logs: `aarch64-darwin`

python313Packages.py-multiaddr
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6005mm7bwwc1hz4rr0q0xzmx0r8paqgi-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substitute(): ERROR: file &#x27;setup.py&#x27; does not exist</pre>
