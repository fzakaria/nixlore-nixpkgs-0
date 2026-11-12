From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dockerfile: 8.4.6 -> 8.4.7
Date: Thu, 12 Nov 2026 16:21:24 +0000
Message-ID: <587019.c6829257228@nixpkgs.nixlore.dev>
In-Reply-To: <587019@nixpkgs.nixlore.dev>
References: <587019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587019#issuecomment-6829257228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587019`
Commit: [`074e8096a0fadb34be3b7977e0c268cfd2ed086b`](https://github.com/NixOS/nixpkgs/commit/074e8096a0fadb34be3b7977e0c268cfd2ed086b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/074e8096a0fadb34be3b7977e0c268cfd2ed086b..pull/587019/head))
Merge: [`9144c9fb1e859eca85a77334143099104dfbbcf0`](https://github.com/NixOS/nixpkgs/commit/9144c9fb1e859eca85a77334143099104dfbbcf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43255987435/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j3v12k4c0gddz5phhrpamiaax56iwxv5-ocaml5.5.2-dockerfile-8.4.7-doc \
  /nix/store/9mf58cdnyykwygl4mn7rk54xms7j6zbk-ocaml5.5.2-dockerfile-8.4.7 \
  /nix/store/hank4psaln2ivl5hcn57zw8dngw97aqg-ocaml5.5.2-dockerfile-8.4.7-dev \
  /nix/store/qij0mnk3fbfh9c3izmcdnj869w14fisr-ocaml5.5.2-dockerfile-8.4.7-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c204mm4b6kdiyy1llhw802fb2jv850n-ocaml5.5.2-dockerfile-8.4.7-dev \
  /nix/store/19bq8wir7k21sin64j1x3jzp9sc3w59k-ocaml5.5.2-dockerfile-8.4.7-man \
  /nix/store/ny84kkfhqmw2jg2mfhhc7nqfa5m3x72v-ocaml5.5.2-dockerfile-8.4.7-doc \
  /nix/store/rv3w1fmck364hd4vbkmg3w1lgdhizc6d-ocaml5.5.2-dockerfile-8.4.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fi4i26ia1v90982qgxddj52fgk58vh81-ocaml5.5.2-dockerfile-8.4.7-doc \
  /nix/store/zdf4z8cr71aynxnssx1iw5a46fwjr0xg-ocaml5.5.2-dockerfile-8.4.7-dev \
  /nix/store/lskk8ls8iv898ping7kfc5cyvkdplqi3-ocaml5.5.2-dockerfile-8.4.7-man \
  /nix/store/7vg6i08dph7qbwwzcf1n92nx8b456bfy-ocaml5.5.2-dockerfile-8.4.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)
