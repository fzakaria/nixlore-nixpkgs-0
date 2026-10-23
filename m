From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: 2.4.0 -> 3.0.3
Date: Fri, 23 Oct 2026 11:45:33 +0000
Message-ID: <552695.c6364124756@nixpkgs.nixlore.dev>
In-Reply-To: <552695@nixpkgs.nixlore.dev>
References: <552695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552695#issuecomment-6364124756
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552695`
Commit: [`91b2b4159bcb6d4e2a880609acc0005d4c29683b`](https://github.com/NixOS/nixpkgs/commit/91b2b4159bcb6d4e2a880609acc0005d4c29683b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91b2b4159bcb6d4e2a880609acc0005d4c29683b..pull/552695/head))
Merge: [`08a6c65c99db6dcf5b26325295a81fd4b9483e9b`](https://github.com/NixOS/nixpkgs/commit/08a6c65c99db6dcf5b26325295a81fd4b9483e9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39946584928/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hrmy6r08zqnahqn65imbmwq263f09ahy-monitoring-plugins-3.0.3 \
  /nix/store/s5zm90v4z33bdkxnjg0xygkfkwvm9f8s-librenms-26.9.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z25hi4d76idghv3wclj2z095h67sr3c6-librenms-26.9.1.1 \
  /nix/store/1mkh33a9w99r6whv729h19f2hipf4g5z-monitoring-plugins-3.0.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- nagiosPlugins.check_wmi_plus

  :white_check_mark: 2 packages built:

- monitoring-plugins
- librenms

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- monitoring-plugins
- librenms

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
