From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fontmake: 3.11.0 -> 3.11.1
Date: Sun, 23 Nov 2025 06:59:05 +0000
Message-ID: <463993.c3567560953@nixpkgs.nixlore.dev>
In-Reply-To: <463993@nixpkgs.nixlore.dev>
References: <463993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463993#issuecomment-3567560953
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463993`
Commit: [`29424955603650d82ba39b17cc73cc4950970e99`](https://github.com/NixOS/nixpkgs/commit/29424955603650d82ba39b17cc73cc4950970e99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29424955603650d82ba39b17cc73cc4950970e99..pull/463993/head))
Merge: [`4cf83ec129c631a49ef6a34077d7ae92a6307792`](https://github.com/NixOS/nixpkgs/commit/4cf83ec129c631a49ef6a34077d7ae92a6307792)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19606075667

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463993-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0l802p78s7npzphyd10hjw9qgkms1kla-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/39vxx9p76xp8mapnrw1mlfh93vs1ddnz-jetbrains-mono-2.304 \
  /nix/store/36jm4k9738y8rfxl89ml20dbr5l0zcqz-python3.12-fontmake-3.11.1 \
  /nix/store/81ns3ykyxmfrd4hcjqd8xjvlk79p2cq7-python3.12-fontmake-3.11.1-dist \
  /nix/store/wwiif4klfyas3r3wgddz5alx7a6kvwxq-python3.12-gftools-0.9.95 \
  /nix/store/hk85z5b4k1055z7n7vxj7s3yw7lzpvw7-python3.12-gftools-0.9.95-dist \
  /nix/store/0k8y4vg39mf8v70qbpa1ix0zadi2kf6r-python3.12-notobuilder-0-unstable-2025-09-29 \
  /nix/store/s9mih2aizb4cf1nh1mia9rna0n3nligl-python3.12-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/q0gcc07755rmaz21n502j8bhl6knpwm3-python3.13-fontmake-3.11.1 \
  /nix/store/p5krin1n4i7fl22pa2d9vq6dqpmmxrgl-python3.13-fontmake-3.11.1-dist \
  /nix/store/hg9fd77kia4k6qvwwlaiaqjvkw0036ca-python3.13-gftools-0.9.95 \
  /nix/store/dqci7c2nsd81jncaf77z49j5fbd5d0n8-python3.13-gftools-0.9.95-dist \
  /nix/store/kjy3494zycc1adyvdp6qy5sh72lf0f74-python3.13-notobuilder-0-unstable-2025-09-29 \
  /nix/store/y02fw5rlx329qvv77hsq02mhhh8lj061-python3.13-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/24xc2ilcnlqgv4fmmism5i8iad5vlcpq-chilanka-1.7 \
  /nix/store/2by8mzck2wkwvh33q5dnxzcybhrxlx3b-smc-manjari-2.200
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463993-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fxax9s0lb4dp80lnmz9bb97lsx7nh4iy-fira-math-0.3.4-unstable-2023-10-09 \
  /nix/store/6cal87vj9vkn1rd1km7z81wnvxy5zg32-jetbrains-mono-2.304 \
  /nix/store/2cay2f9471jygjrkh5a091dcnynmm236-python3.12-fontmake-3.11.1 \
  /nix/store/lfrmhvfl4sak3y07qr47a52djbbsgscg-python3.12-fontmake-3.11.1-dist \
  /nix/store/djffqr068pjllpvb1l6hzcx9vjwskrrk-python3.12-gftools-0.9.95 \
  /nix/store/3lyhkzhkda7mvr9ficbcj0fgj5fn2cc3-python3.12-gftools-0.9.95-dist \
  /nix/store/f9fs412qlzdxp9z4nsdidfd2rdvxzgqn-python3.12-notobuilder-0-unstable-2025-09-29 \
  /nix/store/iikbqg8qvpiki1madph24fskdxqqdajk-python3.12-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/npbxd39a4bx1kf5apziqcnwrrg2gkl31-python3.13-fontmake-3.11.1 \
  /nix/store/p3bv8gdsm3xsvmz9qd811xcxg0n89dkm-python3.13-fontmake-3.11.1-dist \
  /nix/store/zp180ind9f4bkwpnybqpv0c01r9zvm34-python3.13-gftools-0.9.95 \
  /nix/store/9ffw2ybqfilxn9nan967026wnchv3h43-python3.13-gftools-0.9.95-dist \
  /nix/store/cqhqw0lqsxhj7v3cffzh344lq6xflzww-python3.13-notobuilder-0-unstable-2025-09-29 \
  /nix/store/bnvhg8ykyhdbyqhhfa6kbmg64k1hb6ay-python3.13-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/w3zzb7lfiwcvhjmqdhi0wlpia4k9ryxk-chilanka-1.7 \
  /nix/store/sb3jn69a7a1547pqk8mj6kac1naxw344-smc-manjari-2.200
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463993-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0mrxnnn2wfghh0frmiaqnb7i52bi33gf-jetbrains-mono-2.304 \
  /nix/store/mqrqbrmgjmmbmz639m6q4g6hzdlpnnyn-python3.12-fontmake-3.11.1 \
  /nix/store/k9hp84l65d2dpkvnf3qx8hr46cxigw4j-python3.12-fontmake-3.11.1-dist \
  /nix/store/dn72qizxd1l7iymsc5lnjyaxmxnf3vci-python3.12-gftools-0.9.95 \
  /nix/store/xyqivqkx68l6jlvd8d2idg0c0k4kaba7-python3.12-gftools-0.9.95-dist \
  /nix/store/gyb91mambxmiclaixgk9hwccykrh5946-python3.12-notobuilder-0-unstable-2025-09-29 \
  /nix/store/ij3zy0xzh1y3xqpcz6f9hwhbmp265w90-python3.12-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/gcqa4s3kwkix3hy6f1izliyhv7zfrvgg-python3.13-fontmake-3.11.1 \
  /nix/store/nph9674z0xdbfhk0i6my1flfd4zh8n8h-python3.13-fontmake-3.11.1-dist \
  /nix/store/srs3hyyrimvhk7158cdp8qj14p7dcf0x-python3.13-gftools-0.9.95 \
  /nix/store/3lpcv1n24712w0fw8h4zd5vm9xx3n9h9-python3.13-gftools-0.9.95-dist \
  /nix/store/9lzdvhn9p4q89kdcsaxi2jjwbbl4gq4i-python3.13-notobuilder-0-unstable-2025-09-29 \
  /nix/store/1rmcd2dlkwnsvcsxjx0xcqhhh9il3bhi-python3.13-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/67fn5a8zpm7gj4379lcr9wm3cpw0kr7z-chilanka-1.7 \
  /nix/store/2rsjckk21apm63sl5l7g5z914fvz0k6c-smc-manjari-2.200
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463993-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vwjli5pqavdl7ic256km41y2sy51cfch-jetbrains-mono-2.304 \
  /nix/store/42ipm5p76rl6acyldqg34iisz9jmpgvr-python3.12-fontmake-3.11.1 \
  /nix/store/286njrwya1idw5fgzi6zx1msqw1w4q9m-python3.12-fontmake-3.11.1-dist \
  /nix/store/61nqs21szxmg3hhr5h4h9n27cx8gn02d-python3.12-gftools-0.9.95 \
  /nix/store/axfda90gcv8a6pk63ra1zi421icxdwxn-python3.12-gftools-0.9.95-dist \
  /nix/store/abwm8vi81by2psipscrl7ph94h3n4v75-python3.12-notobuilder-0-unstable-2025-09-29 \
  /nix/store/m8a89fvpdy4dd6326pmm1m7n7xqln7ig-python3.12-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/nvlc4jvss9smjh3vm67kfgms89rz8abx-python3.13-fontmake-3.11.1 \
  /nix/store/gl1i8cyafsb880p8vp5b11av44fhfkkx-python3.13-fontmake-3.11.1-dist \
  /nix/store/n3mn7zph79mgi7w93ivcp9i59grfblqb-python3.13-gftools-0.9.95 \
  /nix/store/npjsn6r303jlqsrisvmkbyy3f9y7x6fc-python3.13-gftools-0.9.95-dist \
  /nix/store/brjb8h412nxvz1w2hv5kr1hk696j28q0-python3.13-notobuilder-0-unstable-2025-09-29 \
  /nix/store/lzif4lwibygp154zk9dsxcwiddlszzad-python3.13-notobuilder-0-unstable-2025-09-29-dist \
  /nix/store/m1rsxn219xkziszqqgva5qls9jpcgrd5-chilanka-1.7 \
  /nix/store/xg8cfb1ns6grmdazpb95xjqlc6n6b3m2-smc-manjari-2.200
```
---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- fira-math
- jetbrains-mono
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- fira-math
- jetbrains-mono
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fira-math

  :white_check_mark: 15 packages built:

- jetbrains-mono
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari

---

Error logs: `x86_64-darwin`

fira-math
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fblxar3yvpxk5vjvi70zf0fx6kk1p23k-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Traceback (most recent call last):
  File &quot;/nix/build/nix-21874-1229542138/source/scripts/build.py&quot;, line 11, in &lt;module&gt;
    import fontmake
ModuleNotFoundError: No module named &#x27;fontmake&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fira-math

  :white_check_mark: 15 packages built:

- jetbrains-mono
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- smc-chilanka
- smc-manjari

---

Error logs: `aarch64-darwin`

fira-math
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fblxar3yvpxk5vjvi70zf0fx6kk1p23k-source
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
Traceback (most recent call last):
  File &quot;/nix/build/nix-4486-20944048/source/scripts/build.py&quot;, line 11, in &lt;module&gt;
    import fontmake
ModuleNotFoundError: No module named &#x27;fontmake&#x27;</pre>
