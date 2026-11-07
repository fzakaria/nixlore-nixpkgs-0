From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 12.3.0 -> 12.3.1
Date: Sat, 07 Nov 2026 14:46:32 +0000
Message-ID: <584457.c6708406212@nixpkgs.nixlore.dev>
In-Reply-To: <584457@nixpkgs.nixlore.dev>
References: <584457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584457#issuecomment-6708406212
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584457`
Commit: [`88435c45d86eaeeaf4338b64b87c67cf52af81ab`](https://github.com/NixOS/nixpkgs/commit/88435c45d86eaeeaf4338b64b87c67cf52af81ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/88435c45d86eaeeaf4338b64b87c67cf52af81ab..pull/584457/head))
Merge: [`d8d62f2a98670c6c6a1db0c18512e713a49f223b`](https://github.com/NixOS/nixpkgs/commit/d8d62f2a98670c6c6a1db0c18512e713a49f223b)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/42382483178/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/0mp7jhfmjacwcw4fiq2qny8xl7fv449a-mitmproxy2swagger-0.15.0 \
  /nix/store/1gqf5x7jqvz5pypkzsay0jwrmrwwlf92-python3.13-mitmproxy-12.3.1 \
  /nix/store/2mvy8wmw8mx400fxy78y35dmr8gic0a3-python3.13-http-tools-6.0.1-dist \
  /nix/store/q08n6v8c488qr9c75d7rbb0b7dr6ssbh-mitmproxy2swagger-0.15.0-dist \
  /nix/store/bpgxb5x9inb5s5fsq88j1dwdahk7f8pv-wapiti-3.3.2-dist \
  /nix/store/0i1z7pfgwvdzkj970jp160ak5v4jf2f4-python3.13-http-tools-6.0.1 \
  /nix/store/klmhawh2qda4dwf6lwidk7fg91d8xa6w-python3.13-mitmproxy-12.3.1-dist \
  /nix/store/xifcndv9bfsf274bqi1979jsrsffi804-python3.14-mitmproxy-12.3.1 \
  /nix/store/j0bm2c8ak7y4p1v60sfhdhd9jqxd6nhv-python3.14-http-tools-6.0.1 \
  /nix/store/06pm132xhgyzwp5miqvs3bng058d6g9n-python3.14-mitmproxy-12.3.1-dist \
  /nix/store/5z3dkf0l400bqcn19bvbmmi54245x6vg-python3.14-mitmproxy-12.3.1 \
  /nix/store/mpiqcyf3d1n29sh0yfjv6icyn0xqmh3b-python3.14-http-tools-6.0.1-dist \
  /nix/store/5lqvq64f0bp6vca5zyc5xbcm1hpn5nyr-python3.14-mitmproxy-12.3.1-dist \
  /nix/store/ffnf5nclf0iqbxyc9ndxv6ndc320xvz7-wapiti-3.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/rpfwqkn6hgk81zm8ix7bcnafbpq1kksx-python3.13-mitmproxy-12.3.1 \
  /nix/store/2dkr94k0ikblcam9ds4ih0sp2shzhg1q-python3.14-http-tools-6.0.1-dist \
  /nix/store/fjyng266p7ycpi340q9csppf4vz0g2k9-wapiti-3.3.2-dist \
  /nix/store/2rrpaxfm8nf1fzgdwd59rjl17ff75xdn-python3.14-mitmproxy-12.3.1 \
  /nix/store/jjrf0jkdzsajq5qp08jpbwhbzbap3bbg-python3.13-http-tools-6.0.1 \
  /nix/store/sz1kbxlp0q18a62pvy153w7a34n0x05r-python3.14-mitmproxy-12.3.1-dist \
  /nix/store/0v16n1gq8axzba8f64nr0ca2z3prnvq8-python3.13-http-tools-6.0.1-dist \
  /nix/store/l76j7j2k0gh6v92iibbkpv8hsph1rz5b-python3.14-mitmproxy-12.3.1-dist \
  /nix/store/vc9314j0qzvzh3dv9kly7ibri6ij0iy6-python3.13-mitmproxy-12.3.1-dist \
  /nix/store/qkrg7abb8xdfbvw5askxg1zs5m66vhrj-wapiti-3.3.2 \
  /nix/store/jk1krsi6pn8v09ami638x7bvqp4y17b5-python3.14-mitmproxy-12.3.1 \
  /nix/store/pwzmb797pbldfjw98r550jiq7s2w7y5r-python3.14-http-tools-6.0.1 \
  /nix/store/zyxxmj8jigc5vxji19dii4rb485ry797-mitmproxy2swagger-0.15.0-dist \
  /nix/store/xia5vsrs0w4ppv5h7xpf830p850rn69z-mitmproxy2swagger-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/i69s9654hk0gxls1smgyhc5lvdbbf3lr-wapiti-3.3.2 \
  /nix/store/d5zxq9yqjsr3f15l9kfyv6y3jrik48w0-python3.13-http-tools-6.0.1 \
  /nix/store/7fjj1w2mf6140yssx33ciwrxpk11jpxx-python3.13-http-tools-6.0.1-dist \
  /nix/store/w9n3ppf8b7776vx1di2s6qzaar0bjsl9-python3.14-mitmproxy-12.3.1-dist \
  /nix/store/8bxz00alysacyz9s6fq3vzg82flspymj-python3.13-mitmproxy-12.3.1-dist \
  /nix/store/03ap0l75f6vgdkp26k7ix1cb2f1pgj5s-wapiti-3.3.2-dist \
  /nix/store/adkiwc2098abycx42i617h0hq8wfwx3k-mitmproxy2swagger-0.15.0 \
  /nix/store/2dagzs22y82nc0l4nniymwbm3m9dnlkn-mitmproxy2swagger-0.15.0-dist \
  /nix/store/llz0df2gk52q2ssmadgmh5zny9q604nf-python3.14-mitmproxy-12.3.1 \
  /nix/store/iz7pblgq5v8bjwaycjvv437b09zwc6v3-python3.14-mitmproxy-12.3.1-dist \
  /nix/store/02zs15zk9g7x77czh9jjp5y181mv5iqj-python3.14-http-tools-6.0.1 \
  /nix/store/8gh7rkfwxq9ycl9lqmsa1aknlg8dqhlb-python3.14-http-tools-6.0.1-dist \
  /nix/store/0ry4gpi2kq8d2942hcn6pxmb6wdch49y-python3.14-mitmproxy-12.3.1 \
  /nix/store/hnbg6sa2bn83d6x4hbfvrrgifbin68h6-python3.13-mitmproxy-12.3.1
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- mobsf
:white_check_mark: 7 packages built:

- mitmproxy
- mitmproxy2swagger
- python313Packages.mitmproxy
- python313Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.http-tools
- wapiti

---
### `aarch64-linux`
:x: 1 package failed to build:

- mobsf
:white_check_mark: 7 packages built:

- mitmproxy
- mitmproxy2swagger
- python313Packages.mitmproxy
- python313Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.http-tools
- wapiti

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- mitmproxy
- mitmproxy2swagger
- python313Packages.http-tools
- python313Packages.mitmproxy
- python314Packages.http-tools
- python314Packages.mitmproxy
- wapiti
