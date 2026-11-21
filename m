From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-xapp: 3.0.4 -> 3.0.5
Date: Sat, 21 Nov 2026 21:47:32 +0000
Message-ID: <591429.c7069723006@nixpkgs.nixlore.dev>
In-Reply-To: <591429@nixpkgs.nixlore.dev>
References: <591429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591429#issuecomment-7069723006
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591429`
Commit: [`dc480d26005ddb545b1bbdb46ccdc0973b98f6da`](https://github.com/NixOS/nixpkgs/commit/dc480d26005ddb545b1bbdb46ccdc0973b98f6da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc480d26005ddb545b1bbdb46ccdc0973b98f6da..pull/591429/head))
Merge: [`275b7d517077906b3cc6ffa8c8fcb6252f8a7a42`](https://github.com/NixOS/nixpkgs/commit/275b7d517077906b3cc6ffa8c8fcb6252f8a7a42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952971404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xwdvip9mzpv7pkvcfmd24grnc92yrbn-themechanger-0.12.1 \
  /nix/store/r9iinnky314nsv8b13d530gm1vbjlgl9-python3.13-python-xapp-3.0.5 \
  /nix/store/dyqrld43h9nzaqqnfj6zija4mh8cl3zz-cinnamon-session-6.6.4 \
  /nix/store/hijrmpv077r7lf8ij2ygj1iq3sv1pzxw-clockenstein-2.0.3 \
  /nix/store/f7yinpv4dsaxllwa7kqvj0hwxabk322d-superlight-1.0.2 \
  /nix/store/67vm8v48f59gc7jiv6qljw8yg7dgkqhb-nemo-6.6.4-man \
  /nix/store/6af4sg5wdx7insi1glr9c22x0k461nps-nemo-seahorse-6.6.0 \
  /nix/store/4brbavpdspx3w5rjr8mdal5361hhpb2b-sticky-1.33 \
  /nix/store/4fdc9za92lxdzfl3x9m8gnrhcx7wzc58-nemo-with-extensions-6.6.4 \
  /nix/store/r39bgg7l40ns6a6p8i6m4la644911bw7-bulky-4.4 \
  /nix/store/kjjsf2yn9bi711g6nnk3yfy45nhhdgb1-xepub-1.0.4 \
  /nix/store/ps13s6qqc9hq3xijkvrly7sk89vqfs0x-velocitty-1.0.8 \
  /nix/store/n16rhfsw8d08c2gb7h9yc2wcn5fkirj7-nemo-python-6.6.0 \
  /nix/store/8n70y9k2x4aw9byr0njdc50pls4xbs0h-nemo-6.6.4 \
  /nix/store/fakwbddcqhcxbwsaw8yr8mbrxj09x9hh-hypnotix-5.8 \
  /nix/store/82pd0bfrsw3b170vb6q17s1pvzknlc26-cinnamon-screensaver-6.6.1 \
  /nix/store/xnl9jknzjvjlzl11ihnf511iscn9kl1a-python3.14-python-xapp-3.0.5 \
  /nix/store/anqvnfia6pj6c1pzmgid1w9wsq9a98dn-nemo-preview-6.6.0 \
  /nix/store/6cwrnaxji6l9i92rqx9w3whffrsq7is0-nemo-fileroller-6.6.0 \
  /nix/store/y4zh0dj0hxn5rhmpvg866fdlzf0vbrpj-cinnamon-gsettings-overrides \
  /nix/store/l0nij5q5c04yh7503yrsz646pq1s84qi-warpinator-2.0.7 \
  /nix/store/bzjg29lfac6annghv30v6hjp5n4f7102-unfold-1.0.4 \
  /nix/store/jbv9wqv3dv5gf6sx8mx4l2lc2c1kv4cm-cinnamon-6.6.9 \
  /nix/store/rbvil4hdfzg4bfb1sbzr8fvgr9rnzm72-nemo-6.6.4-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9990rgsrajssfylwdicvxfihrvbq7c9s-clockenstein-2.0.3 \
  /nix/store/77kn9n3j927hva84bdhw7vi1jfwah4k8-cinnamon-screensaver-6.6.1 \
  /nix/store/fhgn82bbci31r3nlikz4jpyjj69w81mr-nemo-python-6.6.0 \
  /nix/store/3sjz8kridc4ak6pszz0kx491v2skawj3-superlight-1.0.2 \
  /nix/store/lnqr569m0rrwlb9a3h7qxg1cxad2xbq3-xepub-1.0.4 \
  /nix/store/3d52zsn4m6qn2i40cx3qbiv898kbvaga-nemo-fileroller-6.6.0 \
  /nix/store/i6jndd8p2hfvwl1iykbl3hh7c7h3r86x-cinnamon-session-6.6.4 \
  /nix/store/617hlhndzgpc52i3sfc98406n5nriw3p-warpinator-2.0.7 \
  /nix/store/78qfm982fczc6yn5czk0isn3ppy7wbp3-python3.14-python-xapp-3.0.5 \
  /nix/store/vns144rlxi6vhrww1ax7vlbfk9cvyn15-cinnamon-6.6.9 \
  /nix/store/nl2clfp6rzympn2z9qsfa4wh8jciq7pn-nemo-6.6.4-dev \
  /nix/store/fingcf55xyhhb4y0v898irk09bnh0mjq-nemo-preview-6.6.0 \
  /nix/store/7057mrzm5ma1s9649hx5hba4w7zycarl-hypnotix-5.8 \
  /nix/store/zr00p0wsa78vi4vdbrykhbwg397g3191-sticky-1.33 \
  /nix/store/51l74jdszrp852hpyysrfznm32kwvwkb-velocitty-1.0.8 \
  /nix/store/s1qdkapj5bzrd4pgvipjf2bpglk275nb-themechanger-0.12.1 \
  /nix/store/vjqsxni200ib75vsjc1krxi5s88lkxff-nemo-6.6.4-man \
  /nix/store/rv8g46vyhlw5459vhjlzs0z78y4ll9mh-unfold-1.0.4 \
  /nix/store/zd9shjzfpikcwyswxmpy2cvp15ibwri8-bulky-4.4 \
  /nix/store/ry0wg80qrs6w9vymsxa8756f1082b50g-cinnamon-gsettings-overrides \
  /nix/store/w80j0w1bys2f8iljq3nln9q77fdij34p-nemo-6.6.4 \
  /nix/store/m06b0mdkgiagchj1jms7p18myxppgpbk-nemo-seahorse-6.6.0 \
  /nix/store/4f8py5bq4a5n7qv1dl90xfq5ih6y05qf-python3.13-python-xapp-3.0.5 \
  /nix/store/9wv9lijk4vkgsk1d40m2jr92idf47948-nemo-with-extensions-6.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- bulky
- cinnamon
- cinnamon-session
- cinnamon-screensaver
- cinnamon-gsettings-overrides
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- hypnotix
- python314Packages.python-xapp
- sticky
- python313Packages.python-xapp
- superlight
- unfold
- velocitty
- themechanger
- xepub
- warpinator
- clockenstein

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- bulky
- cinnamon
- cinnamon-session
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- clockenstein
- python314Packages.python-xapp
- sticky
- python313Packages.python-xapp
- themechanger
- unfold
- velocitty
- warpinator
- xepub
- superlight
- hypnotix
