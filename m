From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode: 6.6.0 -> 6.6.1
Date: Mon, 30 Nov 2026 00:18:43 +0000
Message-ID: <595172.c7265155835@nixpkgs.nixlore.dev>
In-Reply-To: <595172@nixpkgs.nixlore.dev>
References: <595172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595172#issuecomment-7265155835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595172`
Commit: [`1eb82d5114ae9423e00731a65ae246904a589df4`](https://github.com/NixOS/nixpkgs/commit/1eb82d5114ae9423e00731a65ae246904a589df4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1eb82d5114ae9423e00731a65ae246904a589df4..pull/595172/head))
Merge: [`3db7a98fb7f09b1e4ee550fa264b46f2cb7cf2aa`](https://github.com/NixOS/nixpkgs/commit/3db7a98fb7f09b1e4ee550fa264b46f2cb7cf2aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46326343290/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iav3la73xgia4dhgpib2dh4gbsi6h45q-minizinc-2.11.0 \
  /nix/store/68z7pwrqna58pv3k073yl71j8qyn8sld-minizinc-ide-2.11.0 \
  /nix/store/1h7lyblmhi99q72hxq4y5cdqnpar3iak-gecode-6.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zr46j4ngb2jyknsb0jasn007l95hhs86-gecode-6.6.1 \
  /nix/store/vx73b6jylc3lfwffdvy1fzlgc17g61ds-minizinc-2.11.0 \
  /nix/store/q3zn1qrgf92w67vfwm6ywqv65yf5bi6j-minizinc-ide-2.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gecode
- minizinc
- minizinc-ide

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gecode
- minizinc
- minizinc-ide

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- gecode
- minizinc
- minizinc-ide
