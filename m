From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 12.2.3 -> 12.3.0
Date: Fri, 23 Oct 2026 05:13:01 +0000
Message-ID: <577623.c6357927900@nixpkgs.nixlore.dev>
In-Reply-To: <577623@nixpkgs.nixlore.dev>
References: <577623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577623#issuecomment-6357927900
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 577623`
Commit: [`6c372655ebcd7c81e57ed93e8338c3250a90e4bd`](https://github.com/NixOS/nixpkgs/commit/6c372655ebcd7c81e57ed93e8338c3250a90e4bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c372655ebcd7c81e57ed93e8338c3250a90e4bd..pull/577623/head))
Merge: [`163897464e95d4da39d85f01d7fd3a85ddc25f6c`](https://github.com/NixOS/nixpkgs/commit/163897464e95d4da39d85f01d7fd3a85ddc25f6c)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39899294203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/2di5y4803laqrp0rbjlc53y8p9mgyncr-mitmproxy2swagger-0.15.0-dist \
  /nix/store/xzlz0f22chgp7yi5hvhw0x8rirjx2s1z-python3.14-http-tools-6.0.1-dist \
  /nix/store/7fdb385aclfm4mx8bdhgj0m8lfwhxw2z-wapiti-3.3.2 \
  /nix/store/zanm16gyg9z3v7sy5x8xcczvckxrgb75-python3.14-http-tools-6.0.1 \
  /nix/store/nqasj0v4vr6qjx83qavg3x40isaqsm9k-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/74vnzkbjf1im6yd7k18gpsjbsj622fzg-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/yg1hdwn8r74splaqf4hhqwv2vsm1pw3g-python3.14-mitmproxy-12.3.0 \
  /nix/store/pdybqfm53whp7512bksgx965syyh39xn-python3.13-http-tools-6.0.1-dist \
  /nix/store/0223p5vhvzjps6p7fv4w1jaa6iic0gqq-mitmproxy2swagger-0.15.0 \
  /nix/store/1wmy3i05hsxcxpg0h9sr19j87hkdlm3g-python3.13-http-tools-6.0.1 \
  /nix/store/kd4kbxfii3x5nqm71nwjxfk01khqfyiv-python3.13-mitmproxy-12.3.0 \
  /nix/store/0c5cxa435i9bqy59s3057sccasplpv6n-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/z2lvw6jbsam6rksawklgfbvc2jlqf79w-wapiti-3.3.2-dist \
  /nix/store/s3rl9rsq92377h8gpf1vqvkmfd6cqkmf-python3.14-mitmproxy-12.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/paww0yikk61y54bk4qw1f05i60wzpj0c-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/151j6rlqa6mbfdphbc81b84gp1dck6iq-python3.13-http-tools-6.0.1-dist \
  /nix/store/flg7spv9iqv6vmzarmwpla4vc36y5i45-python3.13-http-tools-6.0.1 \
  /nix/store/974qz68d542jnrazwjqkpniyaqfxlyq7-mitmproxy2swagger-0.15.0 \
  /nix/store/5sx3bkz425qda6f6r190m85y33kwwbk6-python3.14-mitmproxy-12.3.0 \
  /nix/store/5mjndiql574cvzwad0r0y51fvz5nsgzl-python3.14-http-tools-6.0.1-dist \
  /nix/store/9z0fw826cj5phg9fi9x16kpj8igsxw8n-python3.13-mitmproxy-12.3.0 \
  /nix/store/4lpirlfilw2331irjbg3vdrxrphl1914-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/azg4k7aqbrm0ag78xz4c8jhddc8hga5j-wapiti-3.3.2-dist \
  /nix/store/rvhd1ggfpzcnj6jq5w3dsjhf3yks54i8-python3.14-mitmproxy-12.3.0 \
  /nix/store/3awqslbb45d6sx51dmgs04pm53am60mf-mitmproxy2swagger-0.15.0-dist \
  /nix/store/ps96y62v61lh3lq8x9l72snvvnrjykxw-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/vz08p5cmanw9wmc51f97kzmw357lkq9k-wapiti-3.3.2 \
  /nix/store/y6kyvvvsnpgkmnyj21x01p6zvmn6m7wr-python3.14-http-tools-6.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/kd71xvldlxd3zrwyhz4n4ikbgga0nd34-wapiti-3.3.2 \
  /nix/store/7qrhzx574gvblzxkdbmahibpd22ralhb-python3.13-http-tools-6.0.1 \
  /nix/store/00c9qfhyxn5jfmnfwzfhz5nk32wrg963-python3.13-http-tools-6.0.1-dist \
  /nix/store/dnn95jk2vz2dv56ljbq8f6dgby3xi4ca-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/a2bb0a43a86slkw7srav8rpzgi5m5mpj-python3.13-mitmproxy-12.3.0-dist \
  /nix/store/94iy5z8zcnxv8lwymq0mbiraj6nhy4m7-wapiti-3.3.2-dist \
  /nix/store/qd8h3lw0jcds3qzihk48q8q082jywpcy-mitmproxy2swagger-0.15.0 \
  /nix/store/592gj1dafifgnh3idczmylri8ii4cz1r-mitmproxy2swagger-0.15.0-dist \
  /nix/store/aqfwfwkyplg50akyz65a27x68llxxv1i-python3.14-mitmproxy-12.3.0 \
  /nix/store/fra7xkr9dx96i0zk9pcbqmi7ms6gsv2w-python3.14-mitmproxy-12.3.0-dist \
  /nix/store/bl7zn17gic3ng6gsa3lk89v543i29ly7-python3.14-http-tools-6.0.1 \
  /nix/store/nr1fs6axpqgyqxhkqwh5xlw9pislf9rq-python3.14-http-tools-6.0.1-dist \
  /nix/store/6dbssykavxvy6lxqihvz5h2i66hw7hmk-python3.14-mitmproxy-12.3.0 \
  /nix/store/f1q74x0vxl9d6xsxsjj42hnzxxpjp3ik-python3.13-mitmproxy-12.3.0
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
