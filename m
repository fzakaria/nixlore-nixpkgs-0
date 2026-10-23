From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-shared: 9.0.20 -> 9.0.22
Date: Fri, 23 Oct 2026 02:07:32 +0000
Message-ID: <559712.c6355669137@nixpkgs.nixlore.dev>
In-Reply-To: <559712@nixpkgs.nixlore.dev>
References: <559712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559712#issuecomment-6355669137
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559712`
Commit: [`4b5244400c616e9bc52de0742eb9d425924102a7`](https://github.com/NixOS/nixpkgs/commit/4b5244400c616e9bc52de0742eb9d425924102a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b5244400c616e9bc52de0742eb9d425924102a7..pull/559712/head))
Merge: [`3d48dbc07ce0ab6908b14548109687b57598e6cb`](https://github.com/NixOS/nixpkgs/commit/3d48dbc07ce0ab6908b14548109687b57598e6cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39886722955/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2f3gpbvikjrkc3g5c9bn5km6lr1h20ca-seadrive-gui-3.0.26 \
  /nix/store/qj6y0bjimkmm4j9a8sy45fsfz5vl3a6a-seafile-shared-9.0.22 \
  /nix/store/b635ah7aizn40g2k8yw36v354by0f0q9-seafile-client-9.0.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9ikvyfdpymaw1z45kdca3km2bqvc0f8-seadrive-gui-3.0.26 \
  /nix/store/c67i3bjpy2xs38wcmvbzin5kf20fl37v-seafile-client-9.0.20 \
  /nix/store/03nj04z8z4c2izvrd31k11f6iisgg4s9-seafile-shared-9.0.22
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- seafile-shared
- seafile-client
- seadrive-gui

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- seafile-shared
- seafile-client
- seadrive-gui

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
