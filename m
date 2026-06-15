From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.47.2->0.47.4
Date: Mon, 15 Jun 2026 14:44:17 +0000
Message-ID: <531311.c4709113487@nixpkgs.nixlore.dev>
In-Reply-To: <531311@nixpkgs.nixlore.dev>
References: <531311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531311#issuecomment-4709113487
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7095f96`](https://github.com/Defelo/nixpkgs-review-gha/commit/7095f966ab4fc67ccf3e487ae3c0ce4ab45d4874))

Command: `nixpkgs-review pr 531311`
Commit: [`363fc23dd36305ce266339bbcf44b50da17e5002`](https://github.com/NixOS/nixpkgs/commit/363fc23dd36305ce266339bbcf44b50da17e5002) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/363fc23dd36305ce266339bbcf44b50da17e5002..pull/531311/head))
Merge: [`5fbba141c28a1dd817ed38ec98b4022be41371de`](https://github.com/NixOS/nixpkgs/commit/5fbba141c28a1dd817ed38ec98b4022be41371de)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27553907228/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/v94w7lp9d1pypcb3v7jw56wsjr47dppr-kitty-0.47.4-shell_integration \
  /nix/store/4s1ykpbm1yj6ds7l5rgcmyg0xcfsh8bk-kitty-0.47.4-kitten \
  /nix/store/fybl1p4rr5nnj47mdx5c11kl81hw1pyf-kitty-0.47.4-terminfo \
  /nix/store/ibyqlgsq8if9b3ldd213c6p4mamlbp5x-kitty-0.47.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/ryr832ih7cbsvp9zyc75cr8wm0x5c33w-kitty-0.47.4-kitten \
  /nix/store/flbs5ivkwkm5wlaihgahxlzjpbcf4v17-kitty-0.47.4-shell_integration \
  /nix/store/mf46wam2yfbzpmpji08r6bjhmpx9wlx0-kitty-0.47.4 \
  /nix/store/rgwyfv0vilz59fs44msvz2536sd2n504-kitty-0.47.4-terminfo
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/d0pv2aydd10j5cpnwbk82hycqkhk0rl1-kitty-0.47.4 \
  /nix/store/mjd5yqfhk4zcwasvvk1rkd839v3mcgyg-kitty-0.47.4-shell_integration \
  /nix/store/i9diz78cc025613129r3rvbdwcihpa9p-kitty-0.47.4-terminfo \
  /nix/store/hy9ync65vz85a2w27r9ba5glzi1dab8n-kitty-0.47.4-kitten
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kitty

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kitty

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kitty
