From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: preserve permissions of unpacked ASAR files
Date: Tue, 13 Oct 2026 07:38:58 +0000
Message-ID: <573515.c6140724628@nixpkgs.nixlore.dev>
In-Reply-To: <573515@nixpkgs.nixlore.dev>
References: <573515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573515#issuecomment-6140724628
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#573515](https://github.com/NixOS/nixpkgs/pull/573515)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 573515`
Commit: [`2a66443788262e3de203773264112b003dfb8770`](https://github.com/NixOS/nixpkgs/commit/2a66443788262e3de203773264112b003dfb8770) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a66443788262e3de203773264112b003dfb8770..pull/573515/head))
Merge: [`e7e4c6ac6efa31610cc0493c064d324a0938c727`](https://github.com/NixOS/nixpkgs/commit/e7e4c6ac6efa31610cc0493c064d324a0938c727)

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/38362451624

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- antigravity-ide
- antigravity-ide-fhs
- code-cursor
- code-cursor-fhs
- devin-desktop
- kiro
- kiro-fhs
- vscodium
- vscodium-fhs

  :white_check_mark: 3 packages built:

- vscode
- vscode-fhs
- vscode-with-extensions

---

Error logs: `x86_64-linux`

antigravity-ide
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/43hgaya1lwsw9b05bwa7y5msfgd56ls1-Antigravity-20IDE.tar.gz
source root is Antigravity IDE
setting SOURCE_DATE_EPOCH to timestamp 1786611266 of file &quot;Antigravity
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

code-cursor
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7l2hil0s0lb05saq74pb4v53wx2i5il9-cursor-3.24.9-extracted
source root is cursor-3.24.9-extracted/usr/share/cursor
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

devin-desktop
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/vigpzc3zajp0p2i6y2gm6bawi0hdr1dn-Devin-linux-x64-3.10.48.tar.gz
source root is Devin
setting SOURCE_DATE_EPOCH to timestamp 1790651715 of file &quot;Devin/vk_swiftshader_icd.json&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

kiro
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/pyh8j28f2pdybfz4k8mjmp8kha5g1kcg-kiro-ide-0.12.333-stable-linux-x64.tar.gz
source root is Kiro
setting SOURCE_DATE_EPOCH to timestamp 1781116133 of file &quot;Kiro/resources/app/node_modules.asar&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

vscodium
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cmgbc33iwf5r3xq2b9c9mqc949cd5qgz-VSCodium-linux-x64-1.126.04524.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1791876444 of file &quot;./.attrs.sh&quot;
warning: file &quot;./.attrs.sh&quot; may be generated; SOURCE_DATE_EPOCH may be non-deterministic
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- antigravity-ide
- antigravity-ide-fhs
- code-cursor
- code-cursor-fhs
- vscodium
- vscodium-fhs

  :white_check_mark: 3 packages built:

- vscode
- vscode-fhs
- vscode-with-extensions

---

Error logs: `aarch64-linux`

antigravity-ide
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xw9b6612vr1wbn8mq1xji16a88yn6d09-Antigravity-20IDE.tar.gz
source root is Antigravity IDE
setting SOURCE_DATE_EPOCH to timestamp 1786611633 of file &quot;Antigravity
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

code-cursor
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5lg2xjg4nib4rahrb5vkwycbw9gp9w3w-cursor-3.24.9-extracted
source root is cursor-3.24.9-extracted/usr/share/cursor
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

vscodium
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8lsm0y2jij6gccigwhr70fcsajbvd733-VSCodium-linux-arm64-1.126.04524.tar.gz
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1791876429 of file &quot;./.attrs.sh&quot;
warning: file &quot;./.attrs.sh&quot; may be generated; SOURCE_DATE_EPOCH may be non-deterministic
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;resources/app/node_modules.asar.unpacked/.&#x27;: No such file or directory</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
