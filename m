From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: 3.7.6 -> 3.7.7
Date: Thu, 12 Nov 2026 19:59:42 +0000
Message-ID: <586670.c6834462407@nixpkgs.nixlore.dev>
In-Reply-To: <586670@nixpkgs.nixlore.dev>
References: <586670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586670#issuecomment-6834462407
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586670`
Commit: [`c64cba4c011f52265058d651301322d6c0a1e8e3`](https://github.com/NixOS/nixpkgs/commit/c64cba4c011f52265058d651301322d6c0a1e8e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c64cba4c011f52265058d651301322d6c0a1e8e3..pull/586670/head))
Merge: [`927abaff3bd6a2fed7392b6b7e2a15ef463cd3bc`](https://github.com/NixOS/nixpkgs/commit/927abaff3bd6a2fed7392b6b7e2a15ef463cd3bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43293027141/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ssfq8549323kvyp0vlm449390zsrk1f-rmount-1.1.0 \
  /nix/store/6ld6z46yqxx9irpm9rxq9b5s7nasbc5w-backintime-qt-1.6.1 \
  /nix/store/nnyjp84n65k1shpy32cv0z2d1pwcfqpb-x2goserver-4.1.0.5 \
  /nix/store/2lj04xw406jqa27v5g9s81hh2qncqkz3-sirikali-1.8.6 \
  /nix/store/qmjnr80f9zz3li320jypyrg356i1n5wm-kdeconnect-kde-26.08.3-devtools \
  /nix/store/q4bg42yv1vashf052x6vycb9yajp3250-backintime-common-1.6.1-doc \
  /nix/store/i555k20flcg8p4jr7n0fb1h6k80jsci3-python3.14-telepresence-0.109 \
  /nix/store/nw75n8v2z4wrhkvc9mzslj3xm108zgsa-kdeconnect-kde-26.08.3-dev \
  /nix/store/pqinw3h2gdwjd7yjgb4j97hdd2f56zns-plasma-bigscreen-6.8.3-debug \
  /nix/store/966b2lzvk5kywyw1rri7zy3i9yw2bpma-sshfs-fuse-3.7.7 \
  /nix/store/j290h1sxfci74cckivd7dy0sh73930n4-sshfs-fuse-3.7.7-man \
  /nix/store/basznqwx6nhqvbrms4l87mla18ppjj5q-plasma-bigscreen-6.8.3-devtools \
  /nix/store/pdqlmf4p38jzancn3nmp7czk8aw7fdl5-plasma-bigscreen-6.8.3 \
  /nix/store/3jbsiargw7xzd9a491lpm9js0y0n6srs-kdeconnect-kde-26.08.3 \
  /nix/store/8knfw911h20ym979kpz8wqa4nsi40fvy-backintime-common-1.6.1-man \
  /nix/store/74aplqhi6nixfl7bh5sz0a3fiw8zdv4b-python3.14-telepresence-0.109-dist \
  /nix/store/2qg28b5af380v31w49z18v6ikkw0lyid-backintime-common-1.6.1 \
  /nix/store/xlpmnm6a7gswrxz4xnv5mkf9acrnjp41-kdeconnect-kde-26.08.3-debug \
  /nix/store/q4z0hjb4zmp9v35nz18ck7hm81qhp88k-plasma-bigscreen-6.8.3-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d40njpj8gi0fkn4yrpf22r0njk8fmja9-plasma-bigscreen-6.8.3 \
  /nix/store/z0zmq5cw5phfibp3wng2bwxqxsgrfbpv-python3.14-telepresence-0.109 \
  /nix/store/2cwcavbbn47q1zf8lb1w9lqlkbjq0flb-sshfs-fuse-3.7.7 \
  /nix/store/8b315vslwmgchzyywdqq6gs512zs0kq3-kdeconnect-kde-26.08.3-dev \
  /nix/store/3dsm64059dkxh3mpawfivxvj7c2dh4k2-kdeconnect-kde-26.08.3-debug \
  /nix/store/bjrnsg2i4ji20fw0zc1aa8jn6y980psi-sshfs-fuse-3.7.7-man \
  /nix/store/fcg66g1fpqnb69j9cqpglca3nva4w64h-plasma-bigscreen-6.8.3-dev \
  /nix/store/24py777xar5cnavi559hzws8s1vk6gyx-python3.14-telepresence-0.109-dist \
  /nix/store/a5cp7d6g4fxzl459ak1jka3qc5aan0i0-kdeconnect-kde-26.08.3 \
  /nix/store/yz45x8kpz1wc25hs0yyfqgigkjlysw3s-plasma-bigscreen-6.8.3-devtools \
  /nix/store/yad4ag5avr560rgx3y3y4brq9wlq0bq2-kdeconnect-kde-26.08.3-devtools \
  /nix/store/kicbd71h51bk4xjnyp1rvqvnnlywfp46-rmount-1.1.0 \
  /nix/store/ymwjkrxm5618rwhqbv2hskpfwsarpdhf-sirikali-1.8.6 \
  /nix/store/716dycbpm7aq589hbkwq9gfbpnxsp9sy-plasma-bigscreen-6.8.3-debug \
  /nix/store/f318jwqrvkjibl11c784rkailmb502gw-x2goserver-4.1.0.5 \
  /nix/store/pmp0kcaky3gdzc9ra51my1jidnw0c28p-backintime-common-1.6.1-doc \
  /nix/store/wsbkb2jlm56w02am312smz9075f64rcn-backintime-qt-1.6.1 \
  /nix/store/ipbinryj8c9snypjxf10w147z7cfww5j-backintime-common-1.6.1 \
  /nix/store/a7dyl71y1rrhp47b12128g9g3kd7f12c-backintime-common-1.6.1-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfd71nc8v0xqg65m29gifi4xdr3s67x4-sshfs-fuse-3.7.7 \
  /nix/store/13x08j4mpsw30k9viabznxqsv1x9zvhw-sshfs-fuse-3.7.7-man
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- backintime-common
- kdePackages.kdeconnect-kde
- backintime (backintime-qt)
- sirikali
- sshfs (sshfs-fuse)
- rmount
- telepresence
- x2goserver
- kdePackages.plasma-bigscreen

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- backintime-common
- backintime (backintime-qt)
- kdePackages.kdeconnect-kde
- sirikali
- sshfs (sshfs-fuse)
- telepresence
- x2goserver
- rmount
- kdePackages.plasma-bigscreen

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sshfs (sshfs-fuse)
