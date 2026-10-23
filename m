From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlmap: 1.10.9 -> 1.10.10
Date: Fri, 23 Oct 2026 02:27:22 +0000
Message-ID: <559342.c6355919123@nixpkgs.nixlore.dev>
In-Reply-To: <559342@nixpkgs.nixlore.dev>
References: <559342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559342#issuecomment-6355919123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559342`
Commit: [`e33a9d6d7d6195a172b2ba1392b9e3a5eee37bb2`](https://github.com/NixOS/nixpkgs/commit/e33a9d6d7d6195a172b2ba1392b9e3a5eee37bb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e33a9d6d7d6195a172b2ba1392b9e3a5eee37bb2..pull/559342/head))
Merge: [`e6f0851c17f1ebe911533876c6383911745f2119`](https://github.com/NixOS/nixpkgs/commit/e6f0851c17f1ebe911533876c6383911745f2119)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39889073555/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqim26n20si5ryyi6xhvpldf0wp70p30-python3.14-sqlmap-1.10.10-dist \
  /nix/store/9gb0vg1sg1gwzcp6n88bsa1dnpv513pq-python3.13-sqlmap-1.10.10 \
  /nix/store/xi26739dm54sg61h44707d2jyv2aa1b9-python3.13-sqlmap-1.10.10-dist \
  /nix/store/5ga40xh711y3zg9j0m8wkaxpahid30zb-python3.14-sqlmap-1.10.10 \
  /nix/store/p3xc64sa6j7nmdmmrdbwlvrv426q0drf-python3.14-sqlmap-1.10.10 \
  /nix/store/36dj2xxx1zjmdir2qpmw5p2baqvr1k8a-python3.14-sqlmap-1.10.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwnkgk22rsnhpq4v7n4bn5mb722imq4d-python3.14-sqlmap-1.10.10 \
  /nix/store/rdalpx3wmz5cfl9ma3z9jha8d7b1fc1p-python3.13-sqlmap-1.10.10-dist \
  /nix/store/av5f3w5yq52i7brcpgff6za7fc8wyd2v-python3.14-sqlmap-1.10.10-dist \
  /nix/store/n63v9yg9pl4hk45z5is9jk9i09wjv31b-python3.13-sqlmap-1.10.10 \
  /nix/store/aaklb5pz6qlsq4pl7kh34h82fd9c74jq-python3.14-sqlmap-1.10.10 \
  /nix/store/291y97rqqi79diqa0h6d3qxqv9vx9x1w-python3.14-sqlmap-1.10.10-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cfjbsik97n7fx7vyikvascsidad55bf-python3.14-sqlmap-1.10.10 \
  /nix/store/s5zfhdirwkklz2r6f125dfxlgcxyjwf5-python3.13-sqlmap-1.10.10 \
  /nix/store/my6lm2j0w40hdss6p86q5807wxa981zj-python3.14-sqlmap-1.10.10-dist \
  /nix/store/aszdfdgsr32bzy1ag8vch4ac9qijmppa-python3.14-sqlmap-1.10.10 \
  /nix/store/3jgphn47ri3567nz11fjf93k8abhdim3-python3.13-sqlmap-1.10.10-dist \
  /nix/store/7hyrqknpb8qiwqn3n6dna6b5zv0bajk9-python3.14-sqlmap-1.10.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.sqlmap
- python314Packages.sqlmap
- sqlmap

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.sqlmap
- sqlmap
- python314Packages.sqlmap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.sqlmap
- python314Packages.sqlmap
- sqlmap
