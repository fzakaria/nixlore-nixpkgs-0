From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexRaw: 1.43.4.10903 -> 1.43.5.11029
Date: Fri, 23 Oct 2026 22:31:06 +0000
Message-ID: <576537.c6376028483@nixpkgs.nixlore.dev>
In-Reply-To: <576537@nixpkgs.nixlore.dev>
References: <576537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576537#issuecomment-6376028483
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576537`
Commit: [`40c1ef5669972a5759a241eca8843749e23f80cf`](https://github.com/NixOS/nixpkgs/commit/40c1ef5669972a5759a241eca8843749e23f80cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40c1ef5669972a5759a241eca8843749e23f80cf..pull/576537/head))
Merge: [`eb8201acfb9b60c69b9035d8686ca33c70693454`](https://github.com/NixOS/nixpkgs/commit/eb8201acfb9b60c69b9035d8686ca33c70693454)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033861328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhhwbj4i3gwnrpwa58pgi36w82jnphpj-plexmediaserver-1.43.5.11029-6bf8af3f0 \
  /nix/store/18sj5n125abq9cqa7324mb0pqvjimyrv-plexmediaserver-1.43.5.11029-6bf8af3f0-basedb \
  /nix/store/9l55hah8fq5y54wr57kac25isqqy98fn-plexmediaserver-1.43.5.11029-6bf8af3f0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8c365cm0n97a7wbjbka9iiiz5sf6xzh3-plexmediaserver-1.43.5.11029-6bf8af3f0 \
  /nix/store/0bxzpr9vkprpbc4ay4biz5715x9phpn9-plexmediaserver-1.43.5.11029-6bf8af3f0-basedb \
  /nix/store/y02dx9d6rlv05pcd1dvi1va9j9vb5nww-plexmediaserver-1.43.5.11029-6bf8af3f0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- plexRaw
- plex

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- plexRaw
- plex
