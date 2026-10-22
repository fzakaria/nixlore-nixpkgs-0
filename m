From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarp: 4.0.0 -> 4.0.2
Date: Thu, 22 Oct 2026 22:44:12 +0000
Message-ID: <561667.c6352946129@nixpkgs.nixlore.dev>
In-Reply-To: <561667@nixpkgs.nixlore.dev>
References: <561667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561667#issuecomment-6352946129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561667`
Commit: [`589484bada409c32a3811e5214850d39a14a3b99`](https://github.com/NixOS/nixpkgs/commit/589484bada409c32a3811e5214850d39a14a3b99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/589484bada409c32a3811e5214850d39a14a3b99..pull/561667/head))
Merge: [`2e54a8ad7fb9f1557fc5ba860525e0155875cd5a`](https://github.com/NixOS/nixpkgs/commit/2e54a8ad7fb9f1557fc5ba860525e0155875cd5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39856986443/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whmx8kjavgyri169ssk6kr33jb3v297p-yarp-4.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/la9p1h0p5rjrcxxxnwyrk1r3d0z4zya0-yarp-4.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yarp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yarp

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
