From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: fixup and make vscode work
Date: Tue, 20 Jan 2026 16:45:53 +0000
Message-ID: <481670.c3773899324@nixpkgs.nixlore.dev>
In-Reply-To: <481670@nixpkgs.nixlore.dev>
References: <481670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481670#issuecomment-3773899324
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, something is happening with aarch64-darwin too now:
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481670`
Commit: [`6a1b486ad3b39263e651cd772b4051cccf218634`](https://github.com/NixOS/nixpkgs/commit/6a1b486ad3b39263e651cd772b4051cccf218634) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a1b486ad3b39263e651cd772b4051cccf218634..pull/481670/head))
Merge: [`9bfb4bde6fa86132059553cdee3350e149e69c19`](https://github.com/NixOS/nixpkgs/commit/9bfb4bde6fa86132059553cdee3350e149e69c19)

Logs: https://github.com/sempiternal-aurora/nixpkgs-review-gha/actions/runs/21174431954

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---

Error logs: `x86_64-darwin`

isabelle
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building isabelle setup
Building HOL heap
### Building Isabelle/Scala (/nix/build/nix-6366-3595256221/Isabelle2025-2/lib/classes/isabelle.jar) ... (sandbox = relaxed)
### Building Demo (/nix/build/nix-6366-3595256221/Isabelle2025-2/src/Tools/Demo/lib/demo.jar) ... (sandbox = relaxed)
Started at Tue Jan 20 16:42:35 GMT 2026 (polyml-for-isabelle-2025-1_x86_64-darwin on iad20-fj923-ea14963d-0a4a-40f7-bd3a-6eba2484035e-3E4F252A08A5)
ISABELLE_TOOL_JAVA_OPTIONS=&quot;-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m&quot;
ISABELLE_BUILD_OPTIONS=&quot;&quot;

ML_PLATFORM=&quot;x86_64-darwin&quot;
ML_HOME=&quot;/nix/store/zl04r7k9a2jg6np80qgflnm1cvwim7z8-polyml-for-isabelle-2025-1/bin&quot;
ML_SYSTEM=&quot;polyml-for-isabelle-2025-1&quot;
ML_OPTIONS=&quot;--minheap 1000&quot;

2026-01-20 16:42:38.521 java[88449:457322] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- isabelle
- isabelle-components.isabelle-linter
- tlaps

---

Error logs: `aarch64-darwin`

isabelle
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building isabelle setup
Building HOL heap
### Building Isabelle/Scala (/nix/build/nix-6213-2767068561/Isabelle2025-2/lib/classes/isabelle.jar) ... (sandbox = relaxed)
### Building Demo (/nix/build/nix-6213-2767068561/Isabelle2025-2/src/Tools/Demo/lib/demo.jar) ... (sandbox = relaxed)
Started at Tue Jan 20 15:59:24 GMT 2026 (polyml-for-isabelle-2025-1_aarch64-darwin on sat12-bq166-a5bb4b39-81d9-49ce-a323-54ee2195ce05-B644B888D9F6)
ISABELLE_TOOL_JAVA_OPTIONS=&quot;-Djava.awt.headless=true -Xms512m -Xmx4g -Xss16m&quot;
ISABELLE_BUILD_OPTIONS=&quot;&quot;

ML_PLATFORM=&quot;aarch64-darwin&quot;
ML_HOME=&quot;/nix/store/ksa54pg9pgbwkbh55yna5d03ygqn4d5a-polyml-for-isabelle-2025-1/bin&quot;
ML_SYSTEM=&quot;polyml-for-isabelle-2025-1&quot;
ML_OPTIONS=&quot;--minheap 1000&quot;

2026-01-20 15:59:24.910 java[56294:238738] CoreText: System LastResort not available, using built-in copy.
Session Pure/Pure
Session Misc/Tools
Session HOL/HOL (main)
Building Pure ...
*** I/O error: Operation not permitted</pre>
