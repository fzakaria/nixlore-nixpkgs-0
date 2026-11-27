From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwx: 4.6.0 -> 4.7.0
Date: Fri, 27 Nov 2026 12:13:25 +0000
Message-ID: <594005.c7217984487@nixpkgs.nixlore.dev>
In-Reply-To: <594005@nixpkgs.nixlore.dev>
References: <594005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594005#issuecomment-7217984487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594005`
Commit: [`92fae564ed3f9ae62a959081c719aa93e1be4477`](https://github.com/NixOS/nixpkgs/commit/92fae564ed3f9ae62a959081c719aa93e1be4477) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92fae564ed3f9ae62a959081c719aa93e1be4477..pull/594005/head))
Merge: [`4809d14e668cf253cb452d58942e3df4e095cec3`](https://github.com/NixOS/nixpkgs/commit/4809d14e668cf253cb452d58942e3df4e095cec3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45995515121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwzlspflx0fws9g2nxhm14m7iv635wl6-jwx-4.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qa9fzncgbqx9ilp49br2i3240jdwx5xi-jwx-4.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c15d25lg1ipndlrd1xbhaq3z7r755sf6-jwx-4.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jwx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jwx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jwx
