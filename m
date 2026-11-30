From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mktxp: 2.1.0 -> 2.1.1
Date: Mon, 30 Nov 2026 13:45:04 +0000
Message-ID: <595557.c7280300172@nixpkgs.nixlore.dev>
In-Reply-To: <595557@nixpkgs.nixlore.dev>
References: <595557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595557#issuecomment-7280300172
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595557`
Commit: [`a66847a079f044f25b477f257238f5e760ba3e7e`](https://github.com/NixOS/nixpkgs/commit/a66847a079f044f25b477f257238f5e760ba3e7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a66847a079f044f25b477f257238f5e760ba3e7e..pull/595557/head))
Merge: [`28e04ccc3cf9981c77c673bbe018ec73fee677e7`](https://github.com/NixOS/nixpkgs/commit/28e04ccc3cf9981c77c673bbe018ec73fee677e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46431223661/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kaji9mi9p3i64s2plbpkgrzyc96r0bwn-mktxp-2.1.1-dist \
  /nix/store/7bdsgfyr2xvmjw2mbjnmwacfqspa6z7z-mktxp-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v30vkwa8mpkrhgqhrhjr6f8ww4yl7lra-mktxp-2.1.1 \
  /nix/store/wx63wsg1v9bc44z5gi0bz15d15l75bs0-mktxp-2.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mktxp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mktxp
