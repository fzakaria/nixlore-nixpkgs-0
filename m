From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.sqlite-utils: 3.39 -> 4.0;python3Packages.sqlite-migrate: 0.1b -> 0.2
Date: Sat, 11 Jul 2026 07:56:27 +0000
Message-ID: <540655.c4943716388@nixpkgs.nixlore.dev>
In-Reply-To: <540655@nixpkgs.nixlore.dev>
References: <540655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540655#issuecomment-4943716388
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540655`
Commit: [`00240a8f4914a255d9339b699201ac5e33089c95`](https://github.com/NixOS/nixpkgs/commit/00240a8f4914a255d9339b699201ac5e33089c95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00240a8f4914a255d9339b699201ac5e33089c95..pull/540655/head))
Merge: [`3f8e15cdab4020ef006b576955e2a4aa6fc72344`](https://github.com/NixOS/nixpkgs/commit/3f8e15cdab4020ef006b576955e2a4aa6fc72344)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29144915707/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/izvjxzd9mkljr34msynf865sj1266m8y-python3.13-github-to-sqlite-2.9-dist \
  /nix/store/gzcq9r6a51zqbpb7jrckabn1xrp8a1rl-python3.13-github-to-sqlite-2.9 \
  /nix/store/nrhf856ss03cpaahvr2jwliymxy70dm5-cloudgoat-2.5.0-dist \
  /nix/store/zvfmzxkpbm573w36incvwpj372yhp11l-python3.14-sqlite-migrate-0.2 \
  /nix/store/mvqhzhfmyyv3f74g10djxg6vcxamkhdr-python3.13-sqlite-utils-4.0 \
  /nix/store/ydf6m4z0gdi5vs7fkql86mrjrzbnn4vd-python3.14-sqlite-migrate-0.2-dist \
  /nix/store/308xdmvlsw7g148a024hl0w3vd0x93is-python3.13-sqlite-migrate-0.2 \
  /nix/store/ik3j3pxxlhgqzghwkwhkzidq5wxfxn7b-python3.14-sqlite-utils-4.0 \
  /nix/store/zjk2h252y89p8iyhb6x9bxv0p4aamkjq-python3.14-github-to-sqlite-2.9-dist \
  /nix/store/azc600ry3gsgxmqb48s8jd92ck0aam6b-cloudgoat-2.5.0 \
  /nix/store/m7v6rfvf91jppsp9aicg6yv9zs93gagd-python3.14-github-to-sqlite-2.9 \
  /nix/store/0riklpjwm0ck74n476j04m4xrd10g7v7-python3.13-sqlite-utils-4.0-dist \
  /nix/store/jny6qk0jz9d2zc36mdqdpp97yws92g2q-python3.14-sqlite-utils-4.0-dist \
  /nix/store/5w29yw3c8jr8irm74k3k8xh9l96iwypd-leet-helix-0-unstable-2026-03-01 \
  /nix/store/x53j480v1hwpxfiqp6rcf0j15n9zrg79-python3.13-sqlite-migrate-0.2-dist \
  /nix/store/jyw50yknz66xh9ja4d2iizqapim7rrs0-leet-helix-0-unstable-2026-03-01-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/manrlafkhfk5hk6wbpfnifqg2c1nhmig-python3.14-github-to-sqlite-2.9 \
  /nix/store/2fjklz7qpc6kl3sxqzjhzf4njg1dfdq0-python3.14-sqlite-utils-4.0 \
  /nix/store/iz1p08izbl3xipa1f186ghqsbf1p6akd-python3.13-sqlite-utils-4.0-dist \
  /nix/store/c92gc0pf4n2m55d43562v9bm3d5jk39n-python3.13-github-to-sqlite-2.9-dist \
  /nix/store/b8pl627mjbx9qv37js6q1k4yzxh4l9fp-leet-helix-0-unstable-2026-03-01 \
  /nix/store/rm7pgivxh6gl66d892lw1f0a5m1l6wg4-python3.14-sqlite-migrate-0.2-dist \
  /nix/store/96xixg0i2vvppk08ihdnm0ybgrmjijxd-python3.14-sqlite-utils-4.0-dist \
  /nix/store/jc71kx0m6rdc0h54hvr5rvdrlri80vi4-python3.14-github-to-sqlite-2.9-dist \
  /nix/store/2ryamwhv61p6isj4933jcskki006af4y-cloudgoat-2.5.0 \
  /nix/store/5bvibirg550pm0jkvk206kq85hjl189y-python3.13-sqlite-migrate-0.2-dist \
  /nix/store/y9g4wlf5cn4z3l4a5915429bxiplqanf-python3.14-sqlite-migrate-0.2 \
  /nix/store/fvs8nhxc421g25dkj7jn0jwrx0s131g1-python3.13-github-to-sqlite-2.9 \
  /nix/store/2ykaw8ds4m7h9ayngg59nlwhwsy593rh-leet-helix-0-unstable-2026-03-01-dist \
  /nix/store/6krip164zxq4xj2r4ai0bifhg764rr93-cloudgoat-2.5.0-dist \
  /nix/store/mv1s385i5agn6f3cl0gwi3p7bz01r9qy-python3.13-sqlite-utils-4.0 \
  /nix/store/s3s1v9rh3aqwy9p3ccwqgm26b4l2jd4x-python3.13-sqlite-migrate-0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mkg4qqz0m9syw3cm2wfzg5gxz4izznmv-python3.13-sqlite-migrate-0.2-dist \
  /nix/store/xgrvqrzh2z1iavshg2h8rmnbknz0q8zv-cloudgoat-2.5.0 \
  /nix/store/1g92ap86avipa4raai6ghshbyrdzd7gc-python3.14-sqlite-utils-4.0 \
  /nix/store/cs7bbmsn7ad8afr56pyadvva1zi3s9l5-python3.13-sqlite-utils-4.0 \
  /nix/store/6jx7a83ymmap74iq85jy8c5qfyf8dlds-python3.14-github-to-sqlite-2.9 \
  /nix/store/5p1jnf15n3vdp8lysadjkldphykchfwi-python3.14-sqlite-migrate-0.2 \
  /nix/store/s965i8wwa24i8dc2d3ax9da7fwfwq2zq-python3.14-sqlite-utils-4.0-dist \
  /nix/store/v0sfby8m1b9qbav11g2qwycapkcgylk0-python3.14-github-to-sqlite-2.9-dist \
  /nix/store/2nw67zaisk9l0v0bqrvl6wzhmwy26713-python3.13-sqlite-migrate-0.2 \
  /nix/store/19idayq1q4rfj9ysqal7zryv12imcvf9-python3.13-sqlite-utils-4.0-dist \
  /nix/store/74dq51s3li7wcga31mmr0ladgff751dy-cloudgoat-2.5.0-dist \
  /nix/store/lhvv351b03p1pm3jcski90pw2wrdqfgx-python3.14-sqlite-migrate-0.2-dist \
  /nix/store/fws981kkl61zjfgj9a7bhf0wjpn44qsb-python3.13-github-to-sqlite-2.9 \
  /nix/store/pyvv8z7l8kcy64pz347i10lvfps3j7jp-leet-helix-0-unstable-2026-03-01-dist \
  /nix/store/iqj87p2byriplkf1kc2pwfywm6y68ir2-python3.13-github-to-sqlite-2.9-dist \
  /nix/store/4vrsv9jb13l2rvb3l65r4rm5rc1j5pnk-leet-helix-0-unstable-2026-03-01
```
---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- python313Packages.llm-tools-quickjs
- python314Packages.llm-tools-quickjs
:x: 74 packages failed to build:

- apm-cli
- azure-cli-extensions.rdbms-connect
- llm
- mycli
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-cmd
- python313Packages.llm-command-r
- python313Packages.llm-deepseek
- python313Packages.llm-docs
- python313Packages.llm-echo
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-reader
- python313Packages.llm-fragments-symbex
- python313Packages.llm-gemini
- python313Packages.llm-gguf
- python313Packages.llm-git
- python313Packages.llm-github-copilot
- python313Packages.llm-grok
- python313Packages.llm-groq
- python313Packages.llm-hacker-news
- python313Packages.llm-jq
- python313Packages.llm-llama-server
- python313Packages.llm-lmstudio
- python313Packages.llm-mistral
- python313Packages.llm-ollama
- python313Packages.llm-openai-plugin
- python313Packages.llm-openrouter
- python313Packages.llm-pdf-to-images
- python313Packages.llm-perplexity
- python313Packages.llm-sentence-transformers
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-github
- python313Packages.llm-tools-datasette
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-sqlite
- python313Packages.llm-venice
- python313Packages.llm-video-frames
- python314Packages.llm
- python314Packages.llm-anthropic
- python314Packages.llm-cmd
- python314Packages.llm-command-r
- python314Packages.llm-deepseek
- python314Packages.llm-docs
- python314Packages.llm-echo
- python314Packages.llm-fragments-github
- python314Packages.llm-fragments-pypi
- python314Packages.llm-fragments-reader
- python314Packages.llm-fragments-symbex
- python314Packages.llm-gemini
- python314Packages.llm-gguf
- python314Packages.llm-git
- python314Packages.llm-github-copilot
- python314Packages.llm-grok
- python314Packages.llm-groq
- python314Packages.llm-hacker-news
- python314Packages.llm-jq
- python314Packages.llm-llama-server
- python314Packages.llm-lmstudio
- python314Packages.llm-mistral
- python314Packages.llm-ollama
- python314Packages.llm-openai-plugin
- python314Packages.llm-openrouter
- python314Packages.llm-pdf-to-images
- python314Packages.llm-perplexity
- python314Packages.llm-sentence-transformers
- python314Packages.llm-templates-fabric
- python314Packages.llm-templates-github
- python314Packages.llm-tools-datasette
- python314Packages.llm-tools-simpleeval
- python314Packages.llm-tools-sqlite
- python314Packages.llm-venice
- python314Packages.llm-video-frames
:white_check_mark: 8 packages built:

- cloudgoat
- github-to-sqlite (python314Packages.github-to-sqlite)
- leet-helix
- python313Packages.github-to-sqlite
- python313Packages.sqlite-migrate
- python313Packages.sqlite-utils
- python314Packages.sqlite-migrate
- sqlite-utils (python314Packages.sqlite-utils)

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- python313Packages.llm-tools-quickjs
- python314Packages.llm-tools-quickjs
:x: 73 packages failed to build:

- apm-cli
- azure-cli-extensions.rdbms-connect
- llm
- mycli
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-cmd
- python313Packages.llm-command-r
- python313Packages.llm-deepseek
- python313Packages.llm-docs
- python313Packages.llm-echo
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-reader
- python313Packages.llm-fragments-symbex
- python313Packages.llm-gemini
- python313Packages.llm-gguf
- python313Packages.llm-git
- python313Packages.llm-github-copilot
- python313Packages.llm-grok
- python313Packages.llm-groq
- python313Packages.llm-hacker-news
- python313Packages.llm-jq
- python313Packages.llm-llama-server
- python313Packages.llm-lmstudio
- python313Packages.llm-mistral
- python313Packages.llm-ollama
- python313Packages.llm-openai-plugin
- python313Packages.llm-openrouter
- python313Packages.llm-pdf-to-images
- python313Packages.llm-perplexity
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-github
- python313Packages.llm-tools-datasette
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-sqlite
- python313Packages.llm-venice
- python313Packages.llm-video-frames
- python314Packages.llm
- python314Packages.llm-anthropic
- python314Packages.llm-cmd
- python314Packages.llm-command-r
- python314Packages.llm-deepseek
- python314Packages.llm-docs
- python314Packages.llm-echo
- python314Packages.llm-fragments-github
- python314Packages.llm-fragments-pypi
- python314Packages.llm-fragments-reader
- python314Packages.llm-fragments-symbex
- python314Packages.llm-gemini
- python314Packages.llm-gguf
- python314Packages.llm-git
- python314Packages.llm-github-copilot
- python314Packages.llm-grok
- python314Packages.llm-groq
- python314Packages.llm-hacker-news
- python314Packages.llm-jq
- python314Packages.llm-llama-server
- python314Packages.llm-lmstudio
- python314Packages.llm-mistral
- python314Packages.llm-ollama
- python314Packages.llm-openai-plugin
- python314Packages.llm-openrouter
- python314Packages.llm-pdf-to-images
- python314Packages.llm-perplexity
- python314Packages.llm-sentence-transformers
- python314Packages.llm-templates-fabric
- python314Packages.llm-templates-github
- python314Packages.llm-tools-datasette
- python314Packages.llm-tools-simpleeval
- python314Packages.llm-tools-sqlite
- python314Packages.llm-venice
- python314Packages.llm-video-frames
:x: 1 package still failing to build (also failed on master):

- python313Packages.llm-sentence-transformers
:white_check_mark: 8 packages built:

- cloudgoat
- github-to-sqlite (python314Packages.github-to-sqlite)
- leet-helix
- python313Packages.github-to-sqlite
- python313Packages.sqlite-migrate
- python313Packages.sqlite-utils
- python314Packages.sqlite-migrate
- sqlite-utils (python314Packages.sqlite-utils)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages marked as broken and skipped:

- python313Packages.llm-tools-quickjs
- python314Packages.llm-tools-quickjs
:x: 72 packages failed to build:

- apm-cli
- azure-cli-extensions.rdbms-connect
- llm
- mycli
- python313Packages.llm
- python313Packages.llm-anthropic
- python313Packages.llm-cmd
- python313Packages.llm-command-r
- python313Packages.llm-deepseek
- python313Packages.llm-docs
- python313Packages.llm-echo
- python313Packages.llm-fragments-github
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-reader
- python313Packages.llm-fragments-symbex
- python313Packages.llm-gemini
- python313Packages.llm-gguf
- python313Packages.llm-git
- python313Packages.llm-github-copilot
- python313Packages.llm-grok
- python313Packages.llm-groq
- python313Packages.llm-hacker-news
- python313Packages.llm-jq
- python313Packages.llm-llama-server
- python313Packages.llm-lmstudio
- python313Packages.llm-mistral
- python313Packages.llm-ollama
- python313Packages.llm-openai-plugin
- python313Packages.llm-openrouter
- python313Packages.llm-pdf-to-images
- python313Packages.llm-perplexity
- python313Packages.llm-templates-fabric
- python313Packages.llm-templates-github
- python313Packages.llm-tools-datasette
- python313Packages.llm-tools-simpleeval
- python313Packages.llm-tools-sqlite
- python313Packages.llm-venice
- python313Packages.llm-video-frames
- python314Packages.llm
- python314Packages.llm-anthropic
- python314Packages.llm-cmd
- python314Packages.llm-command-r
- python314Packages.llm-deepseek
- python314Packages.llm-docs
- python314Packages.llm-echo
- python314Packages.llm-fragments-github
- python314Packages.llm-fragments-pypi
- python314Packages.llm-fragments-reader
- python314Packages.llm-fragments-symbex
- python314Packages.llm-gemini
- python314Packages.llm-gguf
- python314Packages.llm-git
- python314Packages.llm-github-copilot
- python314Packages.llm-grok
- python314Packages.llm-groq
- python314Packages.llm-hacker-news
- python314Packages.llm-jq
- python314Packages.llm-llama-server
- python314Packages.llm-lmstudio
- python314Packages.llm-mistral
- python314Packages.llm-ollama
- python314Packages.llm-openai-plugin
- python314Packages.llm-openrouter
- python314Packages.llm-pdf-to-images
- python314Packages.llm-perplexity
- python314Packages.llm-templates-fabric
- python314Packages.llm-templates-github
- python314Packages.llm-tools-datasette
- python314Packages.llm-tools-simpleeval
- python314Packages.llm-tools-sqlite
- python314Packages.llm-venice
- python314Packages.llm-video-frames
:white_check_mark: 8 packages built:

- cloudgoat
- github-to-sqlite (python314Packages.github-to-sqlite)
- leet-helix
- python313Packages.github-to-sqlite
- python313Packages.sqlite-migrate
- python313Packages.sqlite-utils
- python314Packages.sqlite-migrate
- sqlite-utils (python314Packages.sqlite-utils)
