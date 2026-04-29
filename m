From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 23:28:46 +0000
Message-ID: <513745.c4348239503@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4348239503
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p yarn-berry_4 -p yarn-berry_4.tests -p prettier -p pgadmin4 -p actual-server -p corepack -p dokieli -p eas-cli -p katex`
Commit: [`787490f0408fa31fd7ffd79bec6b8b1cc489d6d5`](https://github.com/NixOS/nixpkgs/commit/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5..pull/513745/head))
Merge: [`a3dbbd779dbdd453bd6433f917aae186584b7c98`](https://github.com/NixOS/nixpkgs/commit/a3dbbd779dbdd453bd6433f917aae186584b7c98)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25126553807

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/zp6pwz331lp7svsa8p15wxjpg8d2v95h-actual-server-26.4.0 \
  /nix/store/534ikx2bpmwigcnib77c3d9hi3z9hvsd-corepack-0.34.7 \
  /nix/store/d78ppk2nb9fb82l18wnql13r57xza8c1-dokieli-0-unstable-2026-04-20 \
  /nix/store/43iwmvmnzcsdkwqprf78yzjkgbgbk0m5-eas-cli-18.7.0 \
  /nix/store/g0s3a7fgkvzz13psv1pz2lac72627hra-katex-0.16.28 \
  /nix/store/cgn85ijir3v3xk7sky7szcihvhxqf9wy-pgadmin-9.14 \
  /nix/store/cjgv43cddd19jgmnc0x7gjx7qigc92gw-pgadmin-9.14-dist \
  /nix/store/dyhx0gc483sn1apbzl3rvqj0ykf13wlp-prettier-3.6.2 \
  /nix/store/z223p16jprq54wk0kb6cmnmbwnm7ffwr-yarn-berry-4.14.1 \
  /nix/store/v8rwmlmmn4wh15a1z2lfmsd8jq6vx9nl-yarn-berry-4.14.1-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/25va5rprp53dfl9yb83snb89dh00443c-actual-server-26.4.0 \
  /nix/store/f5kak7bwn3l7k19h6dgvjmis8l2wivw0-corepack-0.34.7 \
  /nix/store/0qw9cqqykcai5r31g7kqg4ckxgw93jcr-dokieli-0-unstable-2026-04-20 \
  /nix/store/by3aw50gbcvsx1dd2pfizz3ljr6rr5w7-eas-cli-18.7.0 \
  /nix/store/smg90738zqhs8cpmsq6ifmxrcjfrlqg7-katex-0.16.28 \
  /nix/store/c56a3h0vlrwz2b2m1k6vglc0kpnsbf5a-pgadmin-9.14 \
  /nix/store/vwhxhhskmvhy8znfjjqj1di9k7lxiqkb-pgadmin-9.14-dist \
  /nix/store/wdc71x3ym2hbpdsvxmyzvnilirdil5c8-prettier-3.6.2 \
  /nix/store/caaiqgvibrpy1sv3lf6ln09n44xqkbn3-yarn-berry-4.14.1 \
  /nix/store/hdmjr81d4a955rka3gi3bwn0ydxzf3j3-yarn-berry-4.14.1-test-version
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/xjxng1m615q0pgx34k39mbf5isqflxih-actual-server-26.4.0 \
  /nix/store/p1m4zl4d1k537sm1qmj5jk8f2jbrqbly-corepack-0.34.7 \
  /nix/store/alvp26cyxkmy933iwmzb4nd6sgpd87yw-dokieli-0-unstable-2026-04-20 \
  /nix/store/azxy1fr7v0law32dmchbkq7vzrsqs820-eas-cli-18.7.0 \
  /nix/store/7mk0nbky6pa803zgnx1hg7m08ja1m2mn-katex-0.16.28 \
  /nix/store/izgi31mycaza8yqvsima7807rm89q94v-pgadmin-9.14 \
  /nix/store/0abhd356bm9f0rnwdw1yn4rsfm9xrd24-pgadmin-9.14-dist \
  /nix/store/jbzsiyl8z0kl51fj0nwyfpipjwgana1z-prettier-3.6.2 \
  /nix/store/zaapzwawpx811l5ryaxi7n9ml7jmq23p-yarn-berry-4.14.1 \
  /nix/store/jjijvvm3cm7a0idvap6pws9yv5im1jxa-yarn-berry-4.14.1-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/907ja0qvwizgkgsqyalkl0di05pifsyg-actual-server-26.4.0 \
  /nix/store/7q4q7xbpxmkqncnmp6s6v0zgaxaglp5h-corepack-0.34.7 \
  /nix/store/ir2y6617izc37hv15wz509ni2q9wza46-dokieli-0-unstable-2026-04-20 \
  /nix/store/kzync6nsbrfrgx9kip5n6lni8gan4z7m-eas-cli-18.7.0 \
  /nix/store/lf4rm5kg8ijvkr2n98vklfbrywx8ammf-katex-0.16.28 \
  /nix/store/6wix53zkdbvdr3l7b9ygw104hz8wbcry-pgadmin-9.14 \
  /nix/store/ccbgxss3f8m4hma52hgrxj5cbjazzr00-pgadmin-9.14-dist \
  /nix/store/szq79p69f1ks5a55sdwsgh11gwvpyqcr-prettier-3.6.2 \
  /nix/store/fg45v22ljsg3f69pd1a8z95z7lfc07vz-yarn-berry-4.14.1 \
  /nix/store/aziv7scy1jgsbfjvs483gd9yjypq1mip-yarn-berry-4.14.1-test-version
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- actual-server
- corepack
- dokieli
- eas-cli
- katex
- pgadmin4
- pgadmin4.dist (pgadmin4.dist.dist)
- prettier
- yarn-berry_4
- yarn-berry_4.tests.version

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- actual-server
- corepack
- dokieli
- eas-cli
- katex
- pgadmin4
- pgadmin4.dist (pgadmin4.dist.dist)
- prettier
- yarn-berry_4
- yarn-berry_4.tests.version

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- actual-server
- corepack
- dokieli
- eas-cli
- katex
- pgadmin4
- pgadmin4.dist (pgadmin4.dist.dist)
- prettier
- yarn-berry_4
- yarn-berry_4.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- actual-server
- corepack
- dokieli
- eas-cli
- katex
- pgadmin4
- pgadmin4.dist (pgadmin4.dist.dist)
- prettier
- yarn-berry_4
- yarn-berry_4.tests.version
