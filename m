From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python3Packages.{py-multiaddr: 0.0.10 -> 0.0.11;, py-cid:} fix build
Date: Sat, 14 Feb 2026 18:39:49 +0000
Message-ID: <490445.c3902336904@nixpkgs.nixlore.dev>
In-Reply-To: <490445@nixpkgs.nixlore.dev>
References: <490445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490445#issuecomment-3902336904
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490445`
Commit: [`7bf96d32730f9217ac9ddfdcad3b69a171321aaa`](https://github.com/NixOS/nixpkgs/commit/7bf96d32730f9217ac9ddfdcad3b69a171321aaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7bf96d32730f9217ac9ddfdcad3b69a171321aaa..pull/490445/head))
Merge: [`bab804ac1f09f88139a215decc2bcd26fca2a910`](https://github.com/NixOS/nixpkgs/commit/bab804ac1f09f88139a215decc2bcd26fca2a910)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22022290362

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490445-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7pmlaaqjk51nz3pkjjy88gzl909rfwzl-python3.13-ipfshttpclient-0.8.0a2 \
  /nix/store/x33gmipmbg9haidpinl6faz4ccdn76rw-python3.13-ipfshttpclient-0.8.0a2-dist \
  /nix/store/3kd1ifbpfqy3gzaq1gh34xjsi9qgakx3-python3.13-py-cid-0.4.0 \
  /nix/store/aylcmw6wmm2vaw4n8fpc092zzgpbn0n9-python3.13-py-cid-0.4.0-dist \
  /nix/store/93m7z2rsh3580ymq2jx3x61haq9ms7rm-python3.13-py-multiaddr-0.0.11 \
  /nix/store/lb94v4p50qn23h6mrwbp725spvdb1jq8-python3.13-py-multiaddr-0.0.11-dist \
  /nix/store/zln6zvwj6kvrlirphdjmzp733rxjha2n-python3.13-pytest-cid-1.1.2 \
  /nix/store/znd6jsiya9l37w12kvln652z2mnjmxc9-python3.13-pytest-cid-1.1.2-dist \
  /nix/store/rxcpidcxpd3d7i6ms0gi0wbps98s6gq2-python3.14-ipfshttpclient-0.8.0a2 \
  /nix/store/ljn4w4iiz1pzx93wkc94zaw9y5xcyag7-python3.14-ipfshttpclient-0.8.0a2-dist \
  /nix/store/as10nzz0mvpghjz281ydp501mmwy0m7c-python3.14-py-cid-0.4.0 \
  /nix/store/2fk8d08jj5j7rbv36zj6i2h5p4jxpsjl-python3.14-py-cid-0.4.0-dist \
  /nix/store/5vbxsv8zg1fpd2571jk9mn5yh08xgpm1-python3.14-py-multiaddr-0.0.11 \
  /nix/store/hmc1p20cha1z3vzz6wczvf479nc5kk7c-python3.14-py-multiaddr-0.0.11-dist \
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
  /nix/store/d8hjrcli30s6n0vm0agyiydlxsmliljh-python3.13-ipfshttpclient-0.8.0a2 \
  /nix/store/9pdyyw9zqjvv22rwpxs8c78q7b5799rk-python3.13-ipfshttpclient-0.8.0a2-dist \
  /nix/store/kgzl6912s9bc8x1x3wz3na9fzc4zagf3-python3.13-py-cid-0.4.0 \
  /nix/store/zvsy5nravx8bhmw3rz3j5lh8ipmczxsz-python3.13-py-cid-0.4.0-dist \
  /nix/store/l48a7qpb9fk0lwqgawnzrvs09gy1kwls-python3.13-py-multiaddr-0.0.11 \
  /nix/store/2y4s0rmvzpv1xs5cqv2331dflh1pa16m-python3.13-py-multiaddr-0.0.11-dist \
  /nix/store/v2dhyw7lf7ysgpb4sma0d4vjx7vbd5vf-python3.13-pytest-cid-1.1.2 \
  /nix/store/jnl829ffd44g5kkh954wxyiaxbcq8vpv-python3.13-pytest-cid-1.1.2-dist \
  /nix/store/q1m0scblnd56ngaw2h3ig148kbzf827p-python3.14-ipfshttpclient-0.8.0a2 \
  /nix/store/fdm94rilrpw7hjj3z4zrvn8cx2z91v0x-python3.14-ipfshttpclient-0.8.0a2-dist \
  /nix/store/skhz4i736zxayxszg8ylhdwczsj4a100-python3.14-py-cid-0.4.0 \
  /nix/store/vshwxb7pb6m5lk9hmlapdcgr1b0baxn9-python3.14-py-cid-0.4.0-dist \
  /nix/store/m7gmwsljkl37gy6hdz640h6zxbllyl39-python3.14-py-multiaddr-0.0.11 \
  /nix/store/wrfraal39k9z8gxzxczhsx4wpwqwhw9q-python3.14-py-multiaddr-0.0.11-dist \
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
  /nix/store/r2ilzrj3sdl0b7xyw2jryfzivdiniydc-python3.13-ipfshttpclient-0.8.0a2 \
  /nix/store/dfafg97mf370lrpkp266556hzkbn517v-python3.13-ipfshttpclient-0.8.0a2-dist \
  /nix/store/0n68d7h9gqmmlzmfrahp5jfwfw96v26b-python3.13-py-cid-0.4.0 \
  /nix/store/m12ck09lya4r97gzk1wnvqhpjqxj6751-python3.13-py-cid-0.4.0-dist \
  /nix/store/3rs66x6lg3gb6w1yjwghasha87x6v3zv-python3.13-py-multiaddr-0.0.11 \
  /nix/store/fgry87v7q7j34a83cp8rmwrfvr3p8bjd-python3.13-py-multiaddr-0.0.11-dist \
  /nix/store/762nhm7wrvid67fdxpwn25caar72hsxf-python3.13-pytest-cid-1.1.2 \
  /nix/store/4s7hazmm0ippcwdd265gid0q0979nj00-python3.13-pytest-cid-1.1.2-dist \
  /nix/store/hkxrxwhkssl14768m1lnvxsd90ggmdgq-python3.14-ipfshttpclient-0.8.0a2 \
  /nix/store/prm7lsssv8zx2ig1bpzk369j3624h4a4-python3.14-ipfshttpclient-0.8.0a2-dist \
  /nix/store/4j0qf2khknkb4jpfsx27hzhxicqdb50x-python3.14-py-cid-0.4.0 \
  /nix/store/6094psmzpvlb2iv7bkq0glfwqq1xs6wi-python3.14-py-cid-0.4.0-dist \
  /nix/store/5xlphd23iyiv1qzm65v4vs3bfs49nxbf-python3.14-py-multiaddr-0.0.11 \
  /nix/store/qkcdz0pyrrfczza9whb3nvhxybx4s6ll-python3.14-py-multiaddr-0.0.11-dist \
  /nix/store/9sxshcbc3hi6709jb0b5dnsx937v0980-python3.14-pytest-cid-1.1.2 \
  /nix/store/h51jdldcc5rzckkdkvkrxlhdhjbv5v2h-python3.14-pytest-cid-1.1.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist
- python314Packages.ipfshttpclient
- python314Packages.ipfshttpclient.dist
- python314Packages.py-cid
- python314Packages.py-cid.dist
- python314Packages.py-multiaddr
- python314Packages.py-multiaddr.dist
- python314Packages.pytest-cid
- python314Packages.pytest-cid.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist
- python314Packages.ipfshttpclient
- python314Packages.ipfshttpclient.dist
- python314Packages.py-cid
- python314Packages.py-cid.dist
- python314Packages.py-multiaddr
- python314Packages.py-multiaddr.dist
- python314Packages.pytest-cid
- python314Packages.pytest-cid.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 16 packages built:

- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist
- python314Packages.ipfshttpclient
- python314Packages.ipfshttpclient.dist
- python314Packages.py-cid
- python314Packages.py-cid.dist
- python314Packages.py-multiaddr
- python314Packages.py-multiaddr.dist
- python314Packages.pytest-cid
- python314Packages.pytest-cid.dist
