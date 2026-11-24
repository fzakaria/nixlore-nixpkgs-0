From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarqube-cli: 1.11.0.16877 -> 1.12.0.17622
Date: Tue, 24 Nov 2026 07:21:19 +0000
Message-ID: <591939.c7124896670@nixpkgs.nixlore.dev>
In-Reply-To: <591939@nixpkgs.nixlore.dev>
References: <591939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591939#issuecomment-7124896670
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591939`
Commit: [`b981bcfc29ec1245b1b509f12f36e68f6e31be42`](https://github.com/NixOS/nixpkgs/commit/b981bcfc29ec1245b1b509f12f36e68f6e31be42) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b981bcfc29ec1245b1b509f12f36e68f6e31be42..pull/591939/head))
Merge: [`0fd2776c2288581e768342edabef67dedb6d5601`](https://github.com/NixOS/nixpkgs/commit/0fd2776c2288581e768342edabef67dedb6d5601)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45346293297/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bij41xzyxbvgik2wxkxgxq9a8x5xz76f-sonarqube-cli-1.12.0.17622
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rd7z69ifpcn8w4gw901313jf8331c9kl-sonarqube-cli-1.12.0.17622
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4vx9fcs20gcdgzsmwxmjsxdpq4p0yndy-sonarqube-cli-1.12.0.17622
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sonarqube-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sonarqube-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sonarqube-cli
