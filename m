From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: 0.16.22 -> 0.16.26
Date: Sat, 24 Oct 2026 22:57:34 +0000
Message-ID: <578402.c6390600614@nixpkgs.nixlore.dev>
In-Reply-To: <578402@nixpkgs.nixlore.dev>
References: <578402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578402#issuecomment-6390600614
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578402`
Commit: [`5641740f506e6b9ab9422af4170de3f52b556365`](https://github.com/NixOS/nixpkgs/commit/5641740f506e6b9ab9422af4170de3f52b556365) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5641740f506e6b9ab9422af4170de3f52b556365..pull/578402/head))
Merge: [`67f41d3c2f2fee038b0669e052f1fe8f539c727c`](https://github.com/NixOS/nixpkgs/commit/67f41d3c2f2fee038b0669e052f1fe8f539c727c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139800392/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wf381q6i2bynsik89dii6xm135v5ydh6-rtorrent-0.16.26 \
  /nix/store/hnqwr73hrvcw49j82h50277fvpd1byif-rtorrent-0.16.26-man \
  /nix/store/0sjhv3ns2flhshgn1m50yhx5zkb1g1n2-libtorrent-rakshasa-0.16.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjvxxynjzhzaz69lz8hmw487zjg3z80z-rtorrent-0.16.26 \
  /nix/store/qk2d6i57c93v15sv1m5kq0al1iv2nd4b-rtorrent-0.16.26-man \
  /nix/store/ixz7wf8w3f1avn9l27yvzxbz1xiicfca-libtorrent-rakshasa-0.16.26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pl7fsc3iwsxbmkc3krdj69azx34f7m77-rtorrent-0.16.26 \
  /nix/store/vg5sp580v6cikr2q9xb6l60sjfs63a9v-rtorrent-0.16.26-man \
  /nix/store/xvbbjrn4dh91j8iqzvg2npf0b9p9dx58-libtorrent-rakshasa-0.16.26
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libtorrent-rakshasa
- rtorrent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libtorrent-rakshasa
- rtorrent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- libtorrent-rakshasa
- rtorrent
