From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mudlet: 4.20.1 -> 4.22.0
Date: Wed, 01 Jul 2026 17:43:59 +0000
Message-ID: <531384.c4858575918@nixpkgs.nixlore.dev>
In-Reply-To: <531384@nixpkgs.nixlore.dev>
References: <531384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531384#issuecomment-4858575918
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531384`
Commit: `d6c4ddc5bb105fea9bd1a9722f1023c05ad6af82`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mudlet

---

mudlet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: qtOwnPathsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtOwnPathsHook&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/a8smipdx59119diqp27rzifpm8xv3jmn-mudlet-4.21.1/bin /nix/store/a8smipdx59119diqp27rzifpm8xv3jmn-mudlet-4.21.1/sbin /nix/store/a8smipdx59119diqp27rzifpm8xv3jmn-mudlet-4.21.1/libexec /nix/store/a8smipdx59119diqp27rzifpm8xv3jmn-mudlet-4.21.1/Applications
/nix/store/8jim9m2w41g2w8aa3gsxixpkkywpx04c-wrap-qt6-apps-hook/nix-support/setup-hook: line 88: 65747 Done                       find &quot;$targetDir&quot; ! -type d -executable -print0
     65748 Segmentation fault: 11     | while IFS= read -r -d &#x27;&#x27; file; do
    isELF &quot;$file&quot; || isMachO &quot;$file&quot; || continue; if [ -h &quot;$file&quot; ]; then
        target=&quot;$(readlink -e &quot;$file&quot;)&quot;; echo &quot;wrapping $file -&gt; $target&quot;; rm &quot;$file&quot;; makeQtWrapper &quot;$target&quot; &quot;$file&quot;;
    else
        if [ -f &quot;$file&quot; ]; then
            echo &quot;wrapping $file&quot;; wrapQtApp &quot;$file&quot;;
        fi;
    fi;
done</pre>
