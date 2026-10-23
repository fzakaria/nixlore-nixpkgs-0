From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-discovery: 2.1.3 -> 2.1.6
Date: Fri, 23 Oct 2026 00:51:19 +0000
Message-ID: <561210.c6354710830@nixpkgs.nixlore.dev>
In-Reply-To: <561210@nixpkgs.nixlore.dev>
References: <561210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561210#issuecomment-6354710830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561210`
Commit: [`85af12284c71c37c309d65e62765e364f6f791db`](https://github.com/NixOS/nixpkgs/commit/85af12284c71c37c309d65e62765e364f6f791db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85af12284c71c37c309d65e62765e364f6f791db..pull/561210/head))
Merge: [`e09b1a7944b25684f512a4e60f8b00311b681201`](https://github.com/NixOS/nixpkgs/commit/e09b1a7944b25684f512a4e60f8b00311b681201)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39879418962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwa6kv3lm6r7h18ad9hc9i759y2wlgn9-syncthingtray-2.1.7 \
  /nix/store/3jm3c4b7izhrxlrky1znp2ikn5sj85xv-syncthingtray-2.1.7 \
  /nix/store/50jqw3hv17cw4ll4rdns965rzs4ym5kk-syncthing-discovery-2.1.6 \
  /nix/store/p6wqrjcai385lq1wnp3b547vfrc2axlw-syncthing-2.1.6 \
  /nix/store/kl71j2l93bdwvxjdil6z8p022rdvpnfr-syncthing-relay-2.1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhkfx9lxiv3jb17fmj5sx5jbr1nfarl8-syncthingtray-2.1.7 \
  /nix/store/bw4247y84vnj75zvycssjgaxr4pbpfsg-syncthing-2.1.6 \
  /nix/store/vz46wrdwjpwz5dpbvah8db2r87y8r5i9-syncthing-relay-2.1.6 \
  /nix/store/f1hmrhj64kzwb6iwnf6ji3k43wxsp4n2-syncthingtray-2.1.7 \
  /nix/store/4pr0d4agbdazfsq0jhisl01zv28852bj-syncthing-discovery-2.1.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7jf9wbq3821v9rfv8zk30drz26fb0ms-syncthingtray-2.1.7 \
  /nix/store/6xpz2hha6078d7ivgdgahimvsm3gbhmf-syncthingtray-2.1.7 \
  /nix/store/s1hrv6iivx9k40nfmnqib5qw3slphmd0-syncthing-discovery-2.1.6 \
  /nix/store/sbjkafv3hdkc3n11iyp5rcwbfjxfs77k-syncthing-2.1.6 \
  /nix/store/pzjlhnc06lry1j1jjvyvfiffrmnxz7hm-syncthing-relay-2.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- syncthing-discovery
- syncthing-relay
- syncthing
- syncthingtray-minimal
- syncthingtray

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray-minimal
- syncthingtray

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray
- syncthingtray-minimal
