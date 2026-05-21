From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Thu, 21 May 2026 21:49:44 +0000
Message-ID: <491888.c4513058073@nixpkgs.nixlore.dev>
In-Reply-To: <491888@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#issuecomment-4513058073
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491888`
Commit: [`3355e03b71f8eb46265dc0c1203f7211fdf4e85c`](https://github.com/NixOS/nixpkgs/commit/3355e03b71f8eb46265dc0c1203f7211fdf4e85c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3355e03b71f8eb46265dc0c1203f7211fdf4e85c..pull/491888/head))
Merge: [`1b8d7f6ec0216262090965a0beb06c4cf449c638`](https://github.com/NixOS/nixpkgs/commit/1b8d7f6ec0216262090965a0beb06c4cf449c638)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26255003960

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- commet-chat
- commet-chat.debug
- commet-chat.pubcache

---

Error logs: `x86_64-linux`

commet-chat
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fd1x2vksi3nmr3jcfbjqarrrx4rbb1y8-source
source root is source/commet
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/v29cpkx76nfl103dmh2iqdamammrqlpj-fix-hardcoded-flutter-cmd.patch
patching file scripts/codegen.dart
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- commet-chat
- commet-chat.debug
- commet-chat.pubcache

---

Error logs: `aarch64-linux`

commet-chat
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fd1x2vksi3nmr3jcfbjqarrrx4rbb1y8-source
source root is source/commet
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/v29cpkx76nfl103dmh2iqdamammrqlpj-fix-hardcoded-flutter-cmd.patch
patching file scripts/codegen.dart
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>
