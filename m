From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlwrap: 0.46.2 -> 0.48
Date: Wed, 17 Dec 2025 17:18:15 +0000
Message-ID: <452874.c3666372231@nixpkgs.nixlore.dev>
In-Reply-To: <452874@nixpkgs.nixlore.dev>
References: <452874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452874#issuecomment-3666372231
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452874`
Commit: [`7786d2133f9385716b50fb6acd92f864fa230ea8`](https://github.com/NixOS/nixpkgs/commit/7786d2133f9385716b50fb6acd92f864fa230ea8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7786d2133f9385716b50fb6acd92f864fa230ea8..pull/452874/head))
Merge: [`9ad6cca7b64179990405b16b1d4921ff92c01611`](https://github.com/NixOS/nixpkgs/commit/9ad6cca7b64179990405b16b1d4921ff92c01611)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20305840327

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 18 packages built:

- babashka
- cht-sh
- clojure
- frink
- isabelle
- isabelle-components.isabelle-linter
- keylight-cli
- leiningen
- logseq
- maxima
- maxima-ecl
- neil
- pakcs
- rlwrap
- stumpish
- tlaps
- translate-shell
- wxmaxima

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 18 packages built:

- babashka
- cht-sh
- clojure
- frink
- isabelle
- isabelle-components.isabelle-linter
- keylight-cli
- leiningen
- logseq
- maxima
- maxima-ecl
- neil
- pakcs
- rlwrap
- stumpish
- tlaps
- translate-shell
- wxmaxima

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- maxima
- tlaps

  :white_check_mark: 12 packages built:

- babashka
- cht-sh
- clojure
- frink
- keylight-cli
- leiningen
- logseq
- maxima-ecl
- neil
- rlwrap
- stumpish
- translate-shell

---

Error logs: `x86_64-darwin`

isabelle
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building isabelle setup
Building HOL heap
Started at Wed Dec 17 14:31:40 GMT 2025 (polyml-for-isabelle-2025_x86_64-darwin on Mac-1765980948192)
ISABELLE_TOOL_JAVA_OPTIONS=&quot;-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m&quot;
ISABELLE_BUILD_OPTIONS=&quot;&quot;

ML_PLATFORM=&quot;x86_64-darwin&quot;
ML_HOME=&quot;/nix/store/bx6mg1dfidsgd8y337xsla20wyzjv6bx-polyml-for-isabelle-2025/bin&quot;
ML_SYSTEM=&quot;polyml-for-isabelle-2025&quot;
ML_OPTIONS=&quot;--minheap 1000&quot;

2025-12-17 14:31:45.356 java[17436:75728] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- sage
- sageWithDoc
- tlaps

  :white_check_mark: 13 packages built:

- babashka
- cht-sh
- clojure
- frink
- keylight-cli
- leiningen
- logseq
- maxima
- maxima-ecl
- neil
- rlwrap
- stumpish
- translate-shell

---

Error logs: `aarch64-darwin`

isabelle
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building isabelle setup
Building HOL heap
Started at Wed Dec 17 14:36:46 GMT 2025 (polyml-for-isabelle-2025_aarch64-darwin on sjc20-bb714-4add8495-b2b7-4a0a-8dcc-cda001b6d01a-82CDBC953238)
ISABELLE_TOOL_JAVA_OPTIONS=&quot;-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m&quot;
ISABELLE_BUILD_OPTIONS=&quot;&quot;

ML_PLATFORM=&quot;aarch64-darwin&quot;
ML_HOME=&quot;/nix/store/1krg79r5pvf1mhpqcj867sj2lcchbpyp-polyml-for-isabelle-2025/bin&quot;
ML_SYSTEM=&quot;polyml-for-isabelle-2025&quot;
ML_OPTIONS=&quot;--minheap 1000&quot;

2025-12-17 14:36:47.196 java[62837:166738] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>
