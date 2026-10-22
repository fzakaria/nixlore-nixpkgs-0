From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xhtml2pdf: 0.2.17 -> 0.2.29
Date: Thu, 22 Oct 2026 19:20:11 +0000
Message-ID: <562568.c6349267473@nixpkgs.nixlore.dev>
In-Reply-To: <562568@nixpkgs.nixlore.dev>
References: <562568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562568#issuecomment-6349267473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562568`
Commit: [`326366404f0ca6fd94b87e597d54dec9eb0d4461`](https://github.com/NixOS/nixpkgs/commit/326366404f0ca6fd94b87e597d54dec9eb0d4461) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/326366404f0ca6fd94b87e597d54dec9eb0d4461..pull/562568/head))
Merge: [`5a50d4eebea74d3fec80154e9c4c0b2eaa6b0c8e`](https://github.com/NixOS/nixpkgs/commit/5a50d4eebea74d3fec80154e9c4c0b2eaa6b0c8e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39831574136/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dsrr3i4vf3cihq9j4i0n39q7pg5yy14-maigret-0.6.6 \
  /nix/store/a72xdmglza4lb6jwcyi9n98s4iqgad8x-python3.14-xhtml2pdf-0.2.23-dist \
  /nix/store/g51cliv862bgxx5gw1mg960cx8j9ncq5-maigret-0.6.6-dist \
  /nix/store/jfjizi949rj0ggdi2a6mlw598q6x72p9-python3.14-xhtml2pdf-0.2.23 \
  /nix/store/b2dwx191mrdgk7jmsq70c2yj1w8wg5zq-python3.13-xhtml2pdf-0.2.23-dist \
  /nix/store/6rfzvdfpakz85j1y99hqyv28y6wndjl1-python3.13-xhtml2pdf-0.2.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwiwk6i42kf8hxi27ddj3w2hk6v9n0sr-python3.13-xhtml2pdf-0.2.23 \
  /nix/store/l281ihclljar5ppakxs9hzzr4235lay3-python3.14-xhtml2pdf-0.2.23-dist \
  /nix/store/hz8ck2h6jvszaym977wpw44akhjlynsp-python3.13-xhtml2pdf-0.2.23-dist \
  /nix/store/09jc59mrqpxsl6vnljynbni0c1bny5bm-python3.14-xhtml2pdf-0.2.23
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- sasview

  :white_check_mark: 3 packages built:

- python313Packages.xhtml2pdf
- python314Packages.xhtml2pdf
- maigret

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- maigret
- sasview

  :white_check_mark: 2 packages built:

- python314Packages.xhtml2pdf
- python313Packages.xhtml2pdf

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
