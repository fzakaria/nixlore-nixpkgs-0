From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-about: 0.8.4 -> 0.9.0
Date: Fri, 22 May 2026 08:35:49 +0000
Message-ID: <522708.c4517039175@nixpkgs.nixlore.dev>
In-Reply-To: <522708@nixpkgs.nixlore.dev>
References: <522708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522708#issuecomment-4517039175
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522708`
Commit: [`f5dfa65f33c696db72fe0712ce076818556bb54f`](https://github.com/NixOS/nixpkgs/commit/f5dfa65f33c696db72fe0712ce076818556bb54f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5dfa65f33c696db72fe0712ce076818556bb54f..pull/522708/head))
Merge: [`dfc93e86dda441dc81a5c866969fbea2ebaecd90`](https://github.com/NixOS/nixpkgs/commit/dfc93e86dda441dc81a5c866969fbea2ebaecd90)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26269825396

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522708-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/i21sq802kiq0vr357blda34q4gxfx8zs-alcom-1.1.5 \
  /nix/store/qd1c6i9f1h9ihghb2v845lbi2s8dlrpi-cargo-about-0.9.0 \
  /nix/store/d6fgawr8akzxwqhngfcfjvxhhwpyfgqx-graphite-0-unstable-2026-05-02 \
  /nix/store/07wbqy242yzrylimffifsp5dav5g14qp-tracexec-0.17.0 \
  /nix/store/lahphqa6fbavsgf751h08f340nc23crn-zeditor \
  /nix/store/2y6jmyvv62y59a13r342pi0a3h52ni3x-zed-editor-1.3.5 \
  /nix/store/p92y9w485pjyby98nnbvrdjnk09pc1n7-zed-editor-1.3.5-remote_server
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522708-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gsigi5vxkfphj4qp4y4zj0fqggh33yms-alcom-1.1.5 \
  /nix/store/l9hm1bvl1ga6ba3d2xlhaal16jg8gczb-cargo-about-0.9.0 \
  /nix/store/6g4w90brrfcknacjhmhwsqhgmckdrvni-graphite-0-unstable-2026-05-02 \
  /nix/store/bpcvsm56h8inixpy4a2yl22f8jhly69r-tracexec-0.17.0 \
  /nix/store/syzq0nh7p7z3whz96j7p0mcxyvj90z56-zed-editor-1.3.5 \
  /nix/store/whdwsll6l58zjwmciq0m5cak22kc6mwd-zeditor \
  /nix/store/2yxjl2vf50ilhc7671yir2clzz3vjbf1-zed-editor-1.3.5-remote_server
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522708-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8isji5pla9xifk98s6mynxy4kyi5r84d-cargo-about-0.9.0 \
  /nix/store/z0wkd02634jz8kmjnq5x1rk7lx95cr72-zed-editor-1.3.5 \
  /nix/store/f9dww4c7hyra814iwgp5xj8qx9k8fq6d-zed-editor-1.3.5-remote_server
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- alcom
- cargo-about
- graphite
- tracexec
- zed-editor
- zed-editor-fhs

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- alcom
- cargo-about
- graphite
- tracexec
- zed-editor
- zed-editor-fhs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- cargo-about
- zed-editor
