From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: 8.3.0 -> 8.4.2
Date: Tue, 20 Oct 2026 14:58:19 +0000
Message-ID: <573029.c6293884578@nixpkgs.nixlore.dev>
In-Reply-To: <573029@nixpkgs.nixlore.dev>
References: <573029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573029#issuecomment-6293884578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573029`
Commit: [`c7875a03fe6e54a10a9ed173970d469335d37141`](https://github.com/NixOS/nixpkgs/commit/c7875a03fe6e54a10a9ed173970d469335d37141) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7875a03fe6e54a10a9ed173970d469335d37141..pull/573029/head))
Merge: [`c9cf4ad075cb62f5fe4ac32fc5efb9dbbbffcb63`](https://github.com/NixOS/nixpkgs/commit/c9cf4ad075cb62f5fe4ac32fc5efb9dbbbffcb63)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39441984625/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9k7hq5v7lqwyy1prgnd7kybhldnnvv49-amiberry-8.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b1ly1zpppgc45v9wxg7lnh5ljpknk3d9-amiberry-8.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amiberry

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amiberry

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
