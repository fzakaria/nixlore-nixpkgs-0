From: "mkannwischer" <mkannwischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slothy: init at 0.2.0
Date: Mon, 11 May 2026 10:20:08 +0000
Message-ID: <518986.c4419680197@nixpkgs.nixlore.dev>
In-Reply-To: <518986@nixpkgs.nixlore.dev>
References: <518986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518986#issuecomment-4419680197
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518986`
Commit: `ffc7d8e04b5cbd11472ed323f093b757825a10da`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 6 packages built:

- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python313Packages.slothy
- python313Packages.slothy.dist
- slothy
- slothy.dist

---

Error logs: `aarch64-darwin`

openroad
<pre>-- Installing: /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/include/sta/Variables.hh
-- Installing: /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/include/sta/SdcNetwork.hh
-- Up-to-date: /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/include/sta
-- Installing: /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/include/sta/StaConfig.hh
-- Installing: /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/bin/openroad
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/bin /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/sbin /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/libexec /nix/store/jnhs3ddvybana5g0d5xxb0gggphkni7n-openroad-26Q2/Applications
/nix/store/f95d8majn9hxfb16s2dba5knhar77jhi-wrap-qt5-apps-hook/nix-support/setup-hook: line 89: 30462 Done                       find &quot;$targetDir&quot; ! -type d -executable -print0
     30463 Segmentation fault: 11     | while IFS= read -r -d &#x27;&#x27; file; do
    isELF &quot;$file&quot; || isMachO &quot;$file&quot; || continue; if [ -h &quot;$file&quot; ]; then
        target=&quot;$(readlink -e &quot;$file&quot;)&quot;; echo &quot;wrapping $file -&gt; $target&quot;; rm &quot;$file&quot;; makeQtWrapper &quot;$target&quot; &quot;$file&quot;;
    else
        if [ -f &quot;$file&quot; ]; then
            echo &quot;wrapping $file&quot;; wrapQtApp &quot;$file&quot;;
        fi;
    fi;
done</pre>
