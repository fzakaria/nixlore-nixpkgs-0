From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 1.4.3 -> 1.5.2
Date: Sat, 30 May 2026 08:14:48 +0000
Message-ID: <525764.c4582232949@nixpkgs.nixlore.dev>
In-Reply-To: <525764@nixpkgs.nixlore.dev>
References: <525764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525764#issuecomment-4582232949
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525764`
Commit: [`cc7a42a1f7b8eb429e0991439a1cee947cf77f08`](https://github.com/NixOS/nixpkgs/commit/cc7a42a1f7b8eb429e0991439a1cee947cf77f08) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc7a42a1f7b8eb429e0991439a1cee947cf77f08..pull/525764/head))
Merge: [`24e455b712db09c5b44e91de378fbe590b58f03b`](https://github.com/NixOS/nixpkgs/commit/24e455b712db09c5b44e91de378fbe590b58f03b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26678608911

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525764-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g3xdfmf50d57nihmbb14m1l4sv4qvaj1-clamav-1.5.2 \
  /nix/store/nn92y1nmk1kcycl9nwff8wmp44ppay7z-perl5.42.0-clamtk-6.18 \
  /nix/store/zmh52ngmrc9a53w90r4mr479vxq9vbw3-perl5.42.0-clamtk-6.18-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525764-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dxklclgjlfaz6ji63fw673jahav94hci-clamav-1.5.2 \
  /nix/store/2my7gr0r92ld36pwg4320zby1xccbfxp-perl5.42.0-clamtk-6.18 \
  /nix/store/4civh0nx74va01xbc6zh3614hv5djnss-perl5.42.0-clamtk-6.18-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525764-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ybnb0pgip5bs0d0kmiv1b3hfvv9nmlr2-clamav-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525764-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1gnfn384wwrwhag1q7q56iq2yjs8z326-clamav-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- clamav
- clamtk

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- clamav
- clamtk

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clamav

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- clamav
