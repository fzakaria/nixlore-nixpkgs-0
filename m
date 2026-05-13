From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Wed, 13 May 2026 15:42:11 +0000
Message-ID: <519796.c4442730567@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-4442730567
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519796`
Commit: `0ca7b18524cd17e959025afba3408ae6abef1e62`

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
  [71ms]  minify  -8.77 MB (estimate)
  [88ms]  bundle  1971 modules
 [437ms] compile  dist/filen
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/bb74nlnwaf7l31zp4jzfc15b1awaa4b2-filen-cli-0.0.36
shrinking /nix/store/bb74nlnwaf7l31zp4jzfc15b1awaa4b2-filen-cli-0.0.36/bin/.filen-wrapped
checking for references to /build/ in /nix/store/bb74nlnwaf7l31zp4jzfc15b1awaa4b2-filen-cli-0.0.36...
patching script interpreter paths in /nix/store/bb74nlnwaf7l31zp4jzfc15b1awaa4b2-filen-cli-0.0.36
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.0.36 in the output of the command /build/source/filen-version --version

Did not find version 0.0.36 in the output of the command /build/source/filen-version --help
</pre>

gitlab-duo
<pre>===&gt; Building for target: bun-linux-x64
[1.631s]  minify  -10.60 MB (estimate)
 [649ms]  bundle  2942 modules
[3.149s] compile  ./bin/duo-linux-x64
===&gt; Successfully built: ./bin/duo-linux-x64
===&gt; All builds completed successfully!
Finished npmBuildHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/67knnvy28klmchigcsc9ly8zjy69y78a-gitlab-duo-8.89.0
shrinking /nix/store/67knnvy28klmchigcsc9ly8zjy69y78a-gitlab-duo-8.89.0/bin/.duo-wrapped
checking for references to /build/ in /nix/store/67knnvy28klmchigcsc9ly8zjy69y78a-gitlab-duo-8.89.0...
patching script interpreter paths in /nix/store/67knnvy28klmchigcsc9ly8zjy69y78a-gitlab-duo-8.89.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 8.89.0 in the output of the command /nix/store/67knnvy28klmchigcsc9ly8zjy69y78a-gitlab-duo-8.89.0/bin/duo --version
</pre>

opencode
<pre>dist/assets/cpp-CofmeUqb.js                                 626.12 kB │ gzip:  44.93 kB │ map:   816.15 kB
dist/assets/ghostty-web-hPjkADvY.js                         652.83 kB │ gzip: 188.68 kB │ map:   793.29 kB
dist/assets/emacs-lisp-C9XAeP06.js                          779.90 kB │ gzip: 196.57 kB │ map:   789.84 kB
dist/assets/index-X0YkwP8W.js                             1,787.77 kB │ gzip: 512.18 kB │ map: 7,132.59 kB
✓ built in 1m 55s

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
building opencode-linux-x64
Running smoke test: dist/opencode-linux-x64/bin/opencode --version
Smoke test failed for opencode-linux-x64: ShellError: Failed with exit code 139
 exitCode: 139,
   stdout: &quot;&quot;,
   stderr: &quot;&quot;,

      at ShellPromise (unknown:75:16)
      at BunShell2 (unknown:191:36)
</pre>
