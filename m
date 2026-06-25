From: "LodWKobku" <LodWKobku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] python3Packages.deeptutor: init at 1.4.2
Date: Thu, 25 Jun 2026 11:24:29 +0000
Message-ID: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[DeepTutor](https://github.com/HKUDS/DeepTutor) is an agent-native learning workspace.

Here is all of the changes:
* [python3Packages.deeptutor](https://github.com/HKUDS/DeepTutor): init at 1.4.2
  * [python3Packages.oauth-cli-kit](https://github.com/pinhua33/oauth-cli-kit): init at 0.1.3
  * [python3Packages.pocketbase](https://github.com/vaphes/pocketbase): init at 0.17.3
  * [python3Packages.llama-index-retrievers-bm25](https://pypi.org/project/llama-index-retrievers-bm25/): init at 0.7.1
    * [python3Packages.bm25s](https://github.com/xhluca/bm25s/): init at 0.3.9
      * [python3Packages.pytrec-eval](https://github.com/cvangysel/pytrec_eval): init at 0.5
  * [python3Packages.wecom-aibot-sdk](https://github.com/xiaowangzhixiao/wecom-aibot-python-sdk): init at 1.0.7
  * [python3Packages.lark-oapi](https://github.com/larksuite/oapi-sdk-python/): added package tests, nix-update-script, optional deps and alias
  * [python3Packages.dingtalk-stream](https://github.com/open-dingtalk/dingtalk-stream-sdk-python/): init at 0.24.3
  * [python3Packages.qq-botpy](https://github.com/tencent-connect/botpy): init at 1.2.1
  * [python3Packages.slackify-markdown](https://github.com/thesmallstar/slackify-markdown-python): init at 0.2.4

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535249
base-commit: f599871f3d6e2a42d000b771f955f376cad6d460
