From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Sun, 24 May 2026 16:36:45 +0000
Message-ID: <519796.c4529359603@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-4529359603
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519796`
Commit: [`943e4c3c705a1b3025348d82d6aada3c442327ec`](https://github.com/NixOS/nixpkgs/commit/943e4c3c705a1b3025348d82d6aada3c442327ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/943e4c3c705a1b3025348d82d6aada3c442327ec..pull/519796/head))
Merge: [`1f42a536712ad97ec0dd768ca3074a0dc3e18800`](https://github.com/NixOS/nixpkgs/commit/1f42a536712ad97ec0dd768ca3074a0dc3e18800)

Logs: https://github.com/daniel-fahey/nixpkgs-review-gha/actions/runs/26363908366

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- filen-cli
- ghui
- gitlab-duo
- opencode

  :white_check_mark: 18 packages built:

- atuin-desktop
- balatro-mod-manager
- bun
- convertx
- duplicati
- equibop
- gleam
- goofcord
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- jxscout
- models-dev
- mystmd
- opencode-desktop
- surrealist
- swagger-typescript-api
- t3code
- windmill

---

Error logs: `x86_64-linux`

filen-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 [894ms]  minify  -8.77 MB (estimate)
 [286ms]  bundle  1971 modules
[1.683s] compile  dist/filen
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/v87wmz1mcxfnjb7vjsafppwwcpsw9nhs-filen-cli-0.0.36
shrinking /nix/store/v87wmz1mcxfnjb7vjsafppwwcpsw9nhs-filen-cli-0.0.36/bin/.filen-wrapped
checking for references to /build/ in /nix/store/v87wmz1mcxfnjb7vjsafppwwcpsw9nhs-filen-cli-0.0.36...
patching script interpreter paths in /nix/store/v87wmz1mcxfnjb7vjsafppwwcpsw9nhs-filen-cli-0.0.36
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.36 in the output of the command /build/source/filen-version --version

Did not find version 0.0.36 in the output of the command /build/source/filen-version --help
</pre>

gitlab-duo
<pre>===&gt; Building for target: bun-linux-x64
 [727ms]  minify  -10.60 MB (estimate)
 [802ms]  bundle  2942 modules
[3.346s] compile  ./bin/duo-linux-x64
===&gt; Successfully built: ./bin/duo-linux-x64
===&gt; All builds completed successfully!
Finished npmBuildHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/p9n0x0sva9whpnis6xq296i0bcbazglb-gitlab-duo-8.89.0
shrinking /nix/store/p9n0x0sva9whpnis6xq296i0bcbazglb-gitlab-duo-8.89.0/bin/.duo-wrapped
checking for references to /build/ in /nix/store/p9n0x0sva9whpnis6xq296i0bcbazglb-gitlab-duo-8.89.0...
patching script interpreter paths in /nix/store/p9n0x0sva9whpnis6xq296i0bcbazglb-gitlab-duo-8.89.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.89.0 in the output of the command /nix/store/p9n0x0sva9whpnis6xq296i0bcbazglb-gitlab-duo-8.89.0/bin/duo --version
</pre>

opencode
<pre>dist/assets/angular-ts-BwZT4LLn.js                          183.87 kB │ gzip:  16.73 kB │ map:   249.42 kB
dist/assets/vue-vine-8moa0y9V.js                            190.27 kB │ gzip:  18.16 kB │ map:   255.24 kB
dist/assets/wolfram-lXgVvXCa.js                             262.44 kB │ gzip:  77.10 kB │ map:   279.68 kB
dist/assets/session-D5UHgqY5.js                             562.29 kB │ gzip: 186.24 kB │ map: 2,149.17 kB
dist/assets/wasm-CG6Dc4jp.js                                622.38 kB │ gzip: 231.20 kB │ map:   622.93 kB
dist/assets/cpp-CofmeUqb.js                                 626.12 kB │ gzip:  44.93 kB │ map:   816.15 kB
dist/assets/ghostty-web-CvmC9blP.js                         652.83 kB │ gzip: 188.68 kB │ map:   793.29 kB
dist/assets/emacs-lisp-C9XAeP06.js                          779.90 kB │ gzip: 196.57 kB │ map:   789.84 kB
dist/assets/index-Dlvg34Z3.js                             1,530.39 kB │ gzip: 454.31 kB │ map: 6,878.04 kB
✓ built in 1m 29s
building opencode-linux-x64
Running smoke test: dist/opencode-linux-x64/bin/opencode --version
Smoke test failed for opencode-linux-x64: ShellError: Failed with exit code 139
 exitCode: 139,
   stdout: &quot;&quot;,
   stderr: &quot;&quot;,

      at ShellPromise (unknown:75:16)
      at BunShell2 (unknown:191:36)
</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- filen-cli
- ghui
- gitlab-duo
- opencode

  :white_check_mark: 17 packages built:

- atuin-desktop
- balatro-mod-manager
- bun
- convertx
- duplicati
- equibop
- gleam
- goofcord
- gowebly
- home-assistant-custom-lovelace-modules.navbar-card
- jxscout
- models-dev
- mystmd
- opencode-desktop
- surrealist
- t3code
- windmill

---

Error logs: `aarch64-linux`

filen-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[1027ms]  minify  -8.33 MB (estimate)
 [187ms]  bundle  1971 modules
[2.363s] compile  dist/filen
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/79l6p35b4vnrldcxb13yxj65aabvdpgd-filen-cli-0.0.36
shrinking /nix/store/79l6p35b4vnrldcxb13yxj65aabvdpgd-filen-cli-0.0.36/bin/.filen-wrapped
checking for references to /build/ in /nix/store/79l6p35b4vnrldcxb13yxj65aabvdpgd-filen-cli-0.0.36...
patching script interpreter paths in /nix/store/79l6p35b4vnrldcxb13yxj65aabvdpgd-filen-cli-0.0.36
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.36 in the output of the command /build/source/filen-version --version

Did not find version 0.0.36 in the output of the command /build/source/filen-version --help
</pre>

gitlab-duo
<pre>===&gt; Building for target: bun-linux-arm64
 [405ms]  minify  -10.60 MB (estimate)
 [383ms]  bundle  2942 modules
 [950ms] compile  ./bin/duo-linux-arm64
===&gt; Successfully built: ./bin/duo-linux-arm64
===&gt; All builds completed successfully!
Finished npmBuildHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/07xpwrwdlpsn3v4kv4vw2nqhlm8rnsx7-gitlab-duo-8.89.0
shrinking /nix/store/07xpwrwdlpsn3v4kv4vw2nqhlm8rnsx7-gitlab-duo-8.89.0/bin/.duo-wrapped
checking for references to /build/ in /nix/store/07xpwrwdlpsn3v4kv4vw2nqhlm8rnsx7-gitlab-duo-8.89.0...
patching script interpreter paths in /nix/store/07xpwrwdlpsn3v4kv4vw2nqhlm8rnsx7-gitlab-duo-8.89.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.89.0 in the output of the command /nix/store/07xpwrwdlpsn3v4kv4vw2nqhlm8rnsx7-gitlab-duo-8.89.0/bin/duo --version
</pre>

opencode
<pre>dist/assets/cpp-CofmeUqb.js                                 626.12 kB │ gzip:  44.93 kB │ map:   816.15 kB
dist/assets/ghostty-web-CvmC9blP.js                         652.83 kB │ gzip: 188.68 kB │ map:   793.29 kB
dist/assets/emacs-lisp-C9XAeP06.js                          779.90 kB │ gzip: 196.57 kB │ map:   789.84 kB
dist/assets/index-Dlvg34Z3.js                             1,530.39 kB │ gzip: 454.31 kB │ map: 6,878.04 kB
✓ built in 48.04s

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
building opencode-linux-arm64
Running smoke test: dist/opencode-linux-arm64/bin/opencode --version
Smoke test failed for opencode-linux-arm64: ShellError: Failed with exit code 139
 exitCode: 139,
   stdout: &quot;&quot;,
   stderr: &quot;&quot;,

      at ShellPromise (unknown:75:16)
      at BunShell2 (unknown:191:36)
</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- duplicati
- ghui

  :white_check_mark: 12 packages built:

- atuin-desktop
- bun
- filen-cli
- gitlab-duo
- gleam
- gowebly
- jxscout
- models-dev
- mystmd
- opencode
- opencode-desktop
- t3code
