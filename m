From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles-unwrapped: 67.5 -> 67.6
Date: Sat, 07 Nov 2026 07:10:06 +0000
Message-ID: <584054.c6703754038@nixpkgs.nixlore.dev>
In-Reply-To: <584054@nixpkgs.nixlore.dev>
References: <584054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584054#issuecomment-6703754038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584054`
Commit: [`7004019998ff79f1b507a33b6b72606a2fe9fa30`](https://github.com/NixOS/nixpkgs/commit/7004019998ff79f1b507a33b6b72606a2fe9fa30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7004019998ff79f1b507a33b6b72606a2fe9fa30..pull/584054/head))
Merge: [`255d22afd28c7214c96ac983e44144f2a4480bab`](https://github.com/NixOS/nixpkgs/commit/255d22afd28c7214c96ac983e44144f2a4480bab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349909513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fqb3jl3vg4nk9zbmqy5v47rslp8vdc7s-bottles-67.6 \
  /nix/store/5a22y70zdq0zw8k74zzwjqgwpxhyiz9x-bottles-unwrapped-67.6
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bottles-unwrapped
- bottles

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
