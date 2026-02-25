From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.claude-agent-sdk: 0.1.39 -> 0.1.41
Date: Wed, 25 Feb 2026 00:30:13 +0000
Message-ID: <493622.c3955565991@nixpkgs.nixlore.dev>
In-Reply-To: <493622@nixpkgs.nixlore.dev>
References: <493622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493622#issuecomment-3955565991
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493622`
Commit: [`a7f3567909f0588b2830bfcbc895ca50d9b90b75`](https://github.com/NixOS/nixpkgs/commit/a7f3567909f0588b2830bfcbc895ca50d9b90b75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7f3567909f0588b2830bfcbc895ca50d9b90b75..pull/493622/head))
Merge: [`e21d32e2000e080587302f0ae6dcae44c82015c7`](https://github.com/NixOS/nixpkgs/commit/e21d32e2000e080587302f0ae6dcae44c82015c7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22374348028

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493622-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9phqbaagsbcj3r4hpk5giamhcpaklh4d-pentestgpt-1.0.0 \
  /nix/store/jm2ig0jv02i37fxg759ahhd7r81dn5c1-pentestgpt-1.0.0-dist \
  /nix/store/xg85wbjwwakbwaqa3j299mc8lwm9d79j-python3.13-claude-agent-sdk-0.1.41 \
  /nix/store/v1miksyh5d8sxaaa56y5fdad2k1as27b-python3.13-claude-agent-sdk-0.1.41-dist \
  /nix/store/h8izgzz5bf44kxql76fa5sg7a7vs4gv9-python3.14-claude-agent-sdk-0.1.41 \
  /nix/store/fg0mim6091mw056pdydfs56ip82xds3p-python3.14-claude-agent-sdk-0.1.41-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493622-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rcixjifybz057gx33bzmj4vy9h4fh8qj-pentestgpt-1.0.0 \
  /nix/store/nw9c1c5skkbcnf1j1zish9mqidjq8m8p-pentestgpt-1.0.0-dist \
  /nix/store/lw3h3iyriymyw16vz7zx8sxrcdp7vzmc-python3.13-claude-agent-sdk-0.1.41 \
  /nix/store/zn3pgjv1ww3g1ykzlbzhw1w2pcrhqac7-python3.13-claude-agent-sdk-0.1.41-dist \
  /nix/store/9y2wmw9zwi36ncq9mbx3qldr1arhsyll-python3.14-claude-agent-sdk-0.1.41 \
  /nix/store/vi7wvqhz68vcxpyz62qvcssg5bmcqj1k-python3.14-claude-agent-sdk-0.1.41-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493622-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dfif8my9lyjyjc2rdv6kvpamzc57yjcz-python3.13-claude-agent-sdk-0.1.41 \
  /nix/store/1hx21aywdwl90mn98jqkkxfyy7jqhgvw-python3.13-claude-agent-sdk-0.1.41-dist \
  /nix/store/axb6iw1lhcgigalml1cmflw5fq6kbjlc-python3.14-claude-agent-sdk-0.1.41 \
  /nix/store/1lmqhx77swa9hdc9zpv0xgjd0hbig7ap-python3.14-claude-agent-sdk-0.1.41-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493622-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cg7i7pd8m3hyjkyhy76acind2yp3zdky-pentestgpt-1.0.0 \
  /nix/store/am35rhjcg2y415195lzr2gybpjp7wwwa-pentestgpt-1.0.0-dist \
  /nix/store/wbacnz9mr2b50azx0xnxhqpak7fdp0a3-python3.13-claude-agent-sdk-0.1.41 \
  /nix/store/nxhnq1711s99ld5s1syskqj1m8pc2ivp-python3.13-claude-agent-sdk-0.1.41-dist \
  /nix/store/rgcj2mdp2gi5kks7qkbn50yvsl2cl69n-python3.14-claude-agent-sdk-0.1.41 \
  /nix/store/b6irvcxjvxv9xl05zymq2gccn6lzf2hl-python3.14-claude-agent-sdk-0.1.41-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- pentestgpt
- pentestgpt.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- pentestgpt
- pentestgpt.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- pentestgpt
- pentestgpt.dist

  :white_check_mark: 4 packages built:

- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- pentestgpt
- pentestgpt.dist
- python313Packages.claude-agent-sdk
- python313Packages.claude-agent-sdk.dist
- python314Packages.claude-agent-sdk
- python314Packages.claude-agent-sdk.dist
