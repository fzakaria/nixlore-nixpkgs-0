From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mitmproxy-rs: 0.12.11 -> 0.12.15
Date: Mon, 26 Oct 2026 12:53:51 +0000
Message-ID: <579190.c6416485078@nixpkgs.nixlore.dev>
In-Reply-To: <579190@nixpkgs.nixlore.dev>
References: <579190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579190#issuecomment-6416485078
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 579190`
Commit: [`a2edae42ce9be0c0899c3586f681f9e8bd070d18`](https://github.com/NixOS/nixpkgs/commit/a2edae42ce9be0c0899c3586f681f9e8bd070d18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2edae42ce9be0c0899c3586f681f9e8bd070d18..pull/579190/head))
Merge: [`06c4ecda75d09543a0ee155ecc5145fbb2588ae6`](https://github.com/NixOS/nixpkgs/commit/06c4ecda75d09543a0ee155ecc5145fbb2588ae6)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/40317597178/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/w1szr824w0iiviqg7yri1wcxbid24r77-mitmproxy2swagger-0.15.0-dist \
  /nix/store/vy89k4n9waf5pcps814q88cvrls0mmql-python3.14-http-tools-6.0.1-dist \
  /nix/store/n9gckahi124dly9bd5qn20rg4kwj158b-python3.13-mitmproxy-rs-0.12.15-dist \
  /nix/store/95wmdxxqpf4ab7bg0jcm40wxxh57r1wc-wapiti-3.3.2 \
  /nix/store/xx7j4mbpk6fp9jd27dv7vzpq2dwcwg7p-python3.14-http-tools-6.0.1 \
  /nix/store/r1qqr12dnyfbn8qp627n67wyalbffmfg-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/gv99f3cp3544jw6firl1ly32b0hrg3mx-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/yq5hhgq4rmaqqfmmjyf4x33v29ar1mr0-python3.14-mitmproxy-12.3.0 \
  /nix/store/c5xwh63wx21i5cx70wd8k4nx9dr21qzg-python3.13-http-tools-6.0.1-dist \
  /nix/store/j4dwz7rr1sssgw4bw3jcvcpcmddg2273-python3.13-mitmproxy-linux-0.12.15 \
  /nix/store/kpydmjay3ckzqif9l35g2rqjq24mlj4f-python3.13-mitmproxy-rs-0.12.15 \
  /nix/store/qwva9py9fqgwpgrx7wfbvg8y3l1dv4rg-python3.14-mitmproxy-linux-0.12.15-dist \
  /nix/store/qfxpqp1sq91zj0h4arjhx313jhsa6dk1-python3.14-mitmproxy-linux-0.12.15 \
  /nix/store/r9j8q4rw1vwniaiymzii6mr9ylf9l6fy-python3.13-mitmproxy-linux-0.12.15-dist \
  /nix/store/0a8lqsfkib9sigdhqkdvqldx5z06ykq5-mitmproxy2swagger-0.15.0 \
  /nix/store/niqs0mh7i0yn03zs9ak2dsmqb0mh2mhd-python3.13-http-tools-6.0.1 \
  /nix/store/50r0jkzysdd31p6ajvn1zj4da0ngcv2q-python3.13-mitmproxy-12.3.0 \
  /nix/store/4qbprchxs2jgzr5bhb93zaz2s8khqy8f-python3.14-mitmproxy-rs-0.12.15 \
  /nix/store/wywrl3gl3pm4kbbgk6irjpyxj0x79x7f-python3.14-mitmproxy-rs-0.12.15-dist \
  /nix/store/m7jmxycmwzpm26dgb9ax0wwf6ywcdr2f-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/ricn3y7ka0ycm73ci3pdj5ci0f9p1xnq-wapiti-3.3.2-dist \
  /nix/store/1jrxsglibmx7q0x1qxqbzffg1ddfirqc-python3.14-mitmproxy-12.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/f25qiw3wmidih0hb5b0xp1mcshz79f19-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/ln0zrsrhxqna6k07pmnpn43xqak39wpi-python3.14-mitmproxy-linux-0.12.15-dist \
  /nix/store/mx4802ynavsn5vsvswfkhc8bq2as5pjn-python3.13-http-tools-6.0.1-dist \
  /nix/store/dcdsp7752sr08a603ijcj1hjxazxhb4b-python3.13-mitmproxy-rs-0.12.15 \
  /nix/store/jwzn16fz0hbxnhsbiwvj22y275jxfbgl-python3.13-http-tools-6.0.1 \
  /nix/store/wm3gxrmnrccw99mlf5ln290hgyc48r32-mitmproxy2swagger-0.15.0 \
  /nix/store/77vn0n08vh333rldhah7mhj9svg2avp5-python3.14-mitmproxy-12.3.0 \
  /nix/store/7iqfnp0f2gdmdjdk4d3x51l5flb4cv15-python3.14-http-tools-6.0.1-dist \
  /nix/store/fzz2f3n2zhqpcxrkkaqj90rs3v5nqjvi-python3.13-mitmproxy-12.3.0 \
  /nix/store/8dhkq9zaklvki9ywwha898kl2zwxqw46-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/12vffxs060xb13bs9rjnk8d18qvkx2x8-python3.13-mitmproxy-linux-0.12.15 \
  /nix/store/k783l45ca08r62viz9wap1fvprh5h1mn-python3.14-mitmproxy-rs-0.12.15 \
  /nix/store/51f7fyqbm2fazyi9vhc2r0zywvw2lzak-python3.14-mitmproxy-rs-0.12.15-dist \
  /nix/store/qrjik0khkqqz5q3i1kq4q2balmn6p86x-python3.14-mitmproxy-linux-0.12.15 \
  /nix/store/wy08pg7kd92pwdnygav7a48am7w36329-wapiti-3.3.2-dist \
  /nix/store/9px5w0875f0sm58xsf3ylsmzj3skkv4c-python3.14-mitmproxy-12.3.0 \
  /nix/store/rpi121vy5k1hxq0i96sh35hmmf0102a8-mitmproxy2swagger-0.15.0-dist \
  /nix/store/6878aq9bbd2z136qavp2p8yj4aarh6zm-python3.13-mitmproxy-linux-0.12.15-dist \
  /nix/store/msmraaiy4wnwfaksv5mkhmgjmpxyf7m2-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/pdaa0gi0c5jmi96wxklnccywhp79h0cj-python3.13-mitmproxy-rs-0.12.15-dist \
  /nix/store/9rhc8x4y263wqd3zcnyh1cxvngsf4013-wapiti-3.3.2 \
  /nix/store/02rdqf9qf1f1i4wdywk6iihd1kqzahnm-python3.14-http-tools-6.0.1
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- mobsf
:white_check_mark: 11 packages built:

- mitmproxy
- mitmproxy2swagger
- python313Packages.mitmproxy
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-rs
- python313Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.mitmproxy-linux
- python314Packages.mitmproxy-rs
- python314Packages.http-tools
- wapiti

---
### `aarch64-linux`
:x: 1 package failed to build:

- mobsf
:white_check_mark: 11 packages built:

- mitmproxy2swagger
- mitmproxy
- python313Packages.mitmproxy
- python313Packages.mitmproxy-linux
- python313Packages.mitmproxy-rs
- python313Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.mitmproxy-linux
- python314Packages.mitmproxy-rs
- python314Packages.http-tools
- wapiti

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 11 packages failed to build:

- mitmproxy
- mitmproxy2swagger
- python313Packages.http-tools
- python313Packages.mitmproxy
- python313Packages.mitmproxy-macos
- python313Packages.mitmproxy-rs
- python314Packages.http-tools
- python314Packages.mitmproxy
- python314Packages.mitmproxy-macos
- python314Packages.mitmproxy-rs
- wapiti
