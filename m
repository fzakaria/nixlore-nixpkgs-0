From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 4.6.0 -> 4.6.1
Date: Thu, 09 Oct 2025 14:15:38 +0000
Message-ID: <449941.c3386082335@nixpkgs.nixlore.dev>
In-Reply-To: <449941@nixpkgs.nixlore.dev>
References: <449941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449941#issuecomment-3386082335
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449941`
Commit: [`b8da5c36f86fd5dd490973b4ef79fd450a463c0b`](https://github.com/NixOS/nixpkgs/commit/b8da5c36f86fd5dd490973b4ef79fd450a463c0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8da5c36f86fd5dd490973b4ef79fd450a463c0b..pull/449941/head))
Merge: [`e7b29fc8ce06bf6421cd074915622f202761837a`](https://github.com/NixOS/nixpkgs/commit/e7b29fc8ce06bf6421cd074915622f202761837a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18372289727

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- musescore

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- musescore

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- musescore

---

Error logs: `x86_64-darwin`

musescore
<pre>Removed plural forms as the target language has less forms.
If this sounds wrong, possibly the target language is not set or recognized.
    Generated 4023 translation(s) (4023 finished and 0 unfinished)
    Ignored 2844 untranslated source text(s)
[1080/1121] Generating musescore_lv.qm
Updating &#x27;/nix/build/nix-20689-2478888368/source/build/share/locale/musescore_lv.qm&#x27;...
    Generated 724 translation(s) (724 finished and 0 unfinished)
    Ignored 6143 untranslated source text(s)
[1081/1121] Generating musescore_ml.qm
FAILED: [code=139] share/locale/musescore_ml.qm /nix/build/nix-20689-2478888368/source/build/share/locale/musescore_ml.qm
cd /nix/build/nix-20689-2478888368/source/build/share/locale &amp;&amp; /nix/store/6cjky7lsm3n9fd1l1yfs084vawf8qs2c-cmake-4.1.1/bin/cmake -E make_directory /nix/build/nix-20689-2478888368/source/build/share/locale &amp;&amp; /nix/store/fwr24mjlvc44lpxmjmvrn0327xc80y3x-qttools-6.9.2/bin/lrelease /nix/build/nix-20689-2478888368/source/share/locale/musescore_ml.ts -qm /nix/build/nix-20689-2478888368/source/build/share/locale/musescore_ml.qm
[1082/1121] Generating musescore_mn_MN.qm
Updating &#x27;/nix/build/nix-20689-2478888368/source/build/share/locale/musescore_mn_MN.qm&#x27;...
    Generated 416 translation(s) (416 finished and 0 unfinished)
    Ignored 6451 untranslated source text(s)
[1083/1121] Generating musescore_mt.qm
Updating &#x27;/nix/build/nix-20689-2478888368/source/build/share/locale/musescore_mt.qm&#x27;...
    Generated 2637 translation(s) (2637 finished and 0 unfinished)
    Ignored 4230 untranslated source text(s)
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- musescore
