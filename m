From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-01-04
Date: Fri, 02 Jan 2026 06:46:42 +0000
Message-ID: <476025.c3704619054@nixpkgs.nixlore.dev>
In-Reply-To: <476025@nixpkgs.nixlore.dev>
References: <476025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476025#issuecomment-3704619054
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#476025](https://github.com/NixOS/nixpkgs/pull/476025)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476025`
Commit: [`10596159004ea14e16f3539be08a3896e2e88bb0`](https://github.com/NixOS/nixpkgs/commit/10596159004ea14e16f3539be08a3896e2e88bb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10596159004ea14e16f3539be08a3896e2e88bb0..pull/476025/head))
Merge: [`ab38adb6c242b8eba9434747efa898076bf34bb5`](https://github.com/NixOS/nixpkgs/commit/ab38adb6c242b8eba9434747efa898076bf34bb5)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/20652498341

---
### `x86_64-linux`

  :x: 1 package failed to build:

- yaziPlugins.no-status

  :white_check_mark: 9 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.git
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mediainfo
- yaziPlugins.mime-ext
- yaziPlugins.mount
- yaziPlugins.piper

---

Error logs: `x86_64-linux`

yaziPlugins.no-status
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wxm2wq8vli0qwxh8kfhw3g26jcv47259-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;LICENSE&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- yaziPlugins.no-status

  :white_check_mark: 9 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.git
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mediainfo
- yaziPlugins.mime-ext
- yaziPlugins.mount
- yaziPlugins.piper

---

Error logs: `aarch64-linux`

yaziPlugins.no-status
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wxm2wq8vli0qwxh8kfhw3g26jcv47259-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;LICENSE&#x27;: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yaziPlugins.no-status

  :white_check_mark: 10 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.git
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.mime-ext
- yaziPlugins.mount
- yaziPlugins.piper

---

Error logs: `x86_64-darwin`

yaziPlugins.no-status
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wxm2wq8vli0qwxh8kfhw3g26jcv47259-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;LICENSE&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yaziPlugins.no-status

  :white_check_mark: 10 packages built:

- yaziPlugins.chmod
- yaziPlugins.diff
- yaziPlugins.git
- yaziPlugins.lazygit
- yaziPlugins.lsar
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.mime-ext
- yaziPlugins.mount
- yaziPlugins.piper

---

Error logs: `aarch64-darwin`

yaziPlugins.no-status
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/wxm2wq8vli0qwxh8kfhw3g26jcv47259-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;LICENSE&#x27;: No such file or directory</pre>
