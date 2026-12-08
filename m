From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Tue, 08 Dec 2026 15:42:09 +0000
Message-ID: <599253.c7522197543@nixpkgs.nixlore.dev>
In-Reply-To: <599253@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#issuecomment-7522197543
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 599253`
Commit: [`2155887a7d81e4e1c1f9bfc36a64c3e930c7decf`](https://github.com/NixOS/nixpkgs/commit/2155887a7d81e4e1c1f9bfc36a64c3e930c7decf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2155887a7d81e4e1c1f9bfc36a64c3e930c7decf..pull/599253/head))
Merge: [`a1a9e1f4e9c20ef96f0db006006802273d14685f`](https://github.com/NixOS/nixpkgs/commit/a1a9e1f4e9c20ef96f0db006006802273d14685f)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/48093754736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/p9078bz8lhzvnidfv6mv1f701h6zlqqs-python3.14-keeper-secrets-manager-core-18.0.0 \
  /nix/store/2lyd29ldi5sk59jl532px16x6v5hknjc-python3.13-keeper-secrets-manager-core-18.0.0 \
  /nix/store/xbm5k0y1y4p9ksq51dpxdwd8wfkg0fn3-python3.14-keeper-secrets-manager-core-18.0.0-dist \
  /nix/store/lrnd6s01qd6q6mk78i3rapb58xjgbr9c-python3.14-keeper-mlkem-1.0.2 \
  /nix/store/nyn304sf5v0b7nssqpiyj7a0k4g706g1-python3.13-keeper-mlkem-1.0.2-dist \
  /nix/store/631hgf2y1h7mig1nxbawf6nhwq9mv93q-python3.14-keeper-pam-webrtc-rs-2.2.14-dist \
  /nix/store/n889mw0bn48iv23hzj9vyj1c5l5ngvkn-python3.13-keeper-pam-webrtc-rs-2.2.14-dist \
  /nix/store/xff64ixjyh0mv4c7784smc3kmw1h0fhr-keeper-commander-18.1.12-dist \
  /nix/store/zq4rhyimh7gagld7jmm952i987rih9yr-python3.13-keeper-pam-webrtc-rs-2.2.14 \
  /nix/store/cjv1zq0l9h6ijrc6wgd5bh4fqxx75ggw-python3.13-keeper-mlkem-1.0.2 \
  /nix/store/p5z6zlplk0b3kw4kgjrcm4kil43vz572-python3.14-keeper-mlkem-1.0.2-dist \
  /nix/store/zlmhrlqff0mpn33bzbqzavwkkd2pdivv-python3.13-keeper-secrets-manager-core-18.0.0-dist \
  /nix/store/81x4692g9l3z82gbvjhw8msfpfrp7vmk-python3.14-keeper-pam-webrtc-rs-2.2.14 \
  /nix/store/d0y1qc9wzajrjlc7g0167wnl8xmxppvv-keeper-commander-18.1.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/5hrkcghahp6dbzca4wyvjqxkapidg535-python3.13-keeper-mlkem-1.0.2 \
  /nix/store/1jaj9lj09hicc0anq20fdq58mfjdwfh8-python3.14-keeper-secrets-manager-core-18.0.0 \
  /nix/store/f2bqjg8b2vh9d7pskzyjp9z3fha0is1n-python3.14-keeper-mlkem-1.0.2-dist \
  /nix/store/rn2wzpsar7vbfphw622zalp71xqnqrbn-python3.13-keeper-secrets-manager-core-18.0.0 \
  /nix/store/gg94ahncaay3zhb562rwhakpw96za4wf-python3.13-keeper-mlkem-1.0.2-dist \
  /nix/store/z9adj752kyiv6nllqfrw1p51kp32jb6m-python3.13-keeper-pam-webrtc-rs-2.2.14 \
  /nix/store/h4y754wimy8hvqnsdx8hhbi0yrl0lqny-keeper-commander-18.1.12 \
  /nix/store/aj25zj44ziffrvsnjnkbdpa0gp585kn3-python3.14-keeper-pam-webrtc-rs-2.2.14-dist \
  /nix/store/lj0c9gdsdk8bv6gx5li36v052xackwi2-keeper-commander-18.1.12-dist \
  /nix/store/1zj0p6w0s16j57g97r6607ga3gsdci2w-python3.14-keeper-mlkem-1.0.2 \
  /nix/store/bn1akj6famcnc0ly2xcp2cdpl0kbv5sc-python3.14-keeper-pam-webrtc-rs-2.2.14 \
  /nix/store/753z97iqyzmc1gcnjkqdprlf33cwmsvj-python3.13-keeper-secrets-manager-core-18.0.0-dist \
  /nix/store/sn5agnqcxj5r8jwzlpwikbnqazymlkr0-python3.13-keeper-pam-webrtc-rs-2.2.14-dist \
  /nix/store/2gdlfrxaj8hvms3ravpvd98msgissfxl-python3.14-keeper-secrets-manager-core-18.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/9x8lwpqf1s5xsx73753cyrmag9j1lvjv-python3.13-keeper-secrets-manager-core-18.0.0 \
  /nix/store/dmdnh1wx6625ksk2saa979an8l9iskdn-python3.14-keeper-mlkem-1.0.2 \
  /nix/store/6v8j4i7l36xdbfkcl199x575dp8chcf4-python3.14-keeper-pam-webrtc-rs-2.2.14 \
  /nix/store/fk87qcpkb51r3nw0jpk7s1c00922c819-python3.13-keeper-pam-webrtc-rs-2.2.14-dist \
  /nix/store/8z00qqxy1nk5h73hz85wbqfrgzggfrip-python3.14-keeper-secrets-manager-core-18.0.0-dist \
  /nix/store/2r98irswhiavzbyll4ja7w1xnd42nkq1-python3.14-keeper-secrets-manager-core-18.0.0 \
  /nix/store/spig4fcqfklc4nf7c6l1032gjyvify13-python3.14-keeper-pam-webrtc-rs-2.2.14-dist \
  /nix/store/8f2dsqhbpy34k2lfx15j1ms33am8mawc-python3.13-keeper-mlkem-1.0.2-dist \
  /nix/store/705h01vr9d4jh96mqbllfiij5xfqqx1c-python3.14-keeper-mlkem-1.0.2-dist \
  /nix/store/600snbw8j6ibryq48lc56xhx28jmfxdk-python3.13-keeper-mlkem-1.0.2 \
  /nix/store/smr18c86a3lf3mwkp6s7dmi97k0vlxmz-python3.13-keeper-pam-webrtc-rs-2.2.14 \
  /nix/store/33rggpwvz5y8clgvj6ipvx0csw9gj0v6-python3.13-keeper-secrets-manager-core-18.0.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- python313Packages.keeper-mlkem
- python313Packages.keeper-pam-webrtc-rs
- python314Packages.keeper-mlkem
- python314Packages.keeper-pam-webrtc-rs
- python313Packages.keeper-secrets-manager-core
- python314Packages.keeper-secrets-manager-core
- keeper-commander

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- python313Packages.keeper-mlkem
- python313Packages.keeper-pam-webrtc-rs
- python314Packages.keeper-mlkem
- python314Packages.keeper-pam-webrtc-rs
- python313Packages.keeper-secrets-manager-core
- python314Packages.keeper-secrets-manager-core
- keeper-commander

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- keeper-commander
:white_check_mark: 6 packages built:

- python313Packages.keeper-mlkem
- python313Packages.keeper-pam-webrtc-rs
- python313Packages.keeper-secrets-manager-core
- python314Packages.keeper-mlkem
- python314Packages.keeper-pam-webrtc-rs
- python314Packages.keeper-secrets-manager-core
