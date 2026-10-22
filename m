From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fireworks-ai: 1.2.11 -> 1.2.26
Date: Thu, 22 Oct 2026 03:19:55 +0000
Message-ID: <566709.c6331848821@nixpkgs.nixlore.dev>
In-Reply-To: <566709@nixpkgs.nixlore.dev>
References: <566709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566709#issuecomment-6331848821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566709`
Commit: [`c25bbbd896797828009a62312ffadf03998dc45a`](https://github.com/NixOS/nixpkgs/commit/c25bbbd896797828009a62312ffadf03998dc45a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c25bbbd896797828009a62312ffadf03998dc45a..pull/566709/head))
Merge: [`3abfeac27ab8b49f25aee2641ef0d3eefc7a94f8`](https://github.com/NixOS/nixpkgs/commit/3abfeac27ab8b49f25aee2641ef0d3eefc7a94f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39707448844/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y7q4wch0v7fskhl5cgsq50x3z67lpikn-python3.14-fireworks-ai-1.2.26-dist \
  /nix/store/dkamav4482dp4751d0l5gszklsa8q4h2-python3.13-langchain-fireworks-1.6.1-dist \
  /nix/store/b5r5y7rdvg4f44d71djvjmm1f1v6lgb8-python3.14-langchain-fireworks-1.6.1-dist \
  /nix/store/qrdad17v372saj7jpcghmrhf2fvsdcxa-python3.13-fireworks-ai-1.2.26-dist \
  /nix/store/ar136kqgyvpz0nq51b4nww5az4gyf1yp-python3.14-langchain-fireworks-1.6.1 \
  /nix/store/f8j2mg47y4jpki3sjw21xd0h4r23h6kg-python3.13-langchain-fireworks-1.6.1 \
  /nix/store/xcn6v504m4wpm7i44disi5g84f4qfp2y-python3.14-fireworks-ai-1.2.26 \
  /nix/store/ph5wm1cwanp453i62kcjb1rjn83kjwcp-python3.13-fireworks-ai-1.2.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5c4bcqapyrmhz0gp2qry081z8n23waii-python3.13-fireworks-ai-1.2.26 \
  /nix/store/4rwc98jis6agdbzh849mcjv5ih9hvw9q-python3.14-fireworks-ai-1.2.26-dist \
  /nix/store/ammqirjsg27q18xqvw0qkkjqqqx688hh-python3.14-langchain-fireworks-1.6.1 \
  /nix/store/x96wi96iggv7jqszi00mmxpxry5vqh7z-python3.13-fireworks-ai-1.2.26-dist \
  /nix/store/gg9d1jiwkxyizm0g1n7fzjcifk44bz54-python3.14-fireworks-ai-1.2.26 \
  /nix/store/v6vybcrf7y6vn1md4n109gjcq2zfdmg7-python3.13-langchain-fireworks-1.6.1-dist \
  /nix/store/q1hfpnfr00nmn6nryxhzrx7vgizmagnz-python3.13-langchain-fireworks-1.6.1 \
  /nix/store/gmc7pdsyyb85n9hsgcg18lpfpll66dmh-python3.14-langchain-fireworks-1.6.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6r51r5yhgrb02hlcdck8kz562z7xjy1-python3.13-langchain-fireworks-1.6.1-dist \
  /nix/store/8n1wdxx0xx5lhpfy5ai3rgkqr5m3zrwf-python3.14-fireworks-ai-1.2.26 \
  /nix/store/ydbwqxhhkqfw9f37k1wyp9pcz5i88qlb-python3.13-fireworks-ai-1.2.26-dist \
  /nix/store/jl71d3s17h597v3wirah7xklaaf22kix-python3.14-fireworks-ai-1.2.26-dist \
  /nix/store/ca9ngsa8c2d8arcv73z6828a9r9mdj1j-python3.14-langchain-fireworks-1.6.1-dist \
  /nix/store/wvb6d4b3ppxcykfbqh76yybr4kixka0a-python3.14-langchain-fireworks-1.6.1 \
  /nix/store/4gbnls2j7p64k287ryw3aihzzm1gg8vp-python3.13-langchain-fireworks-1.6.1 \
  /nix/store/3kvnmyw9jy69f5ns470h2hgrj4nk4rmb-python3.13-fireworks-ai-1.2.26
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
