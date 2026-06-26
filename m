From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modctl: init at 0.2.2
Date: Fri, 26 Jun 2026 07:59:49 +0000
Message-ID: <534946.c4807502123@nixpkgs.nixlore.dev>
In-Reply-To: <534946@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946#issuecomment-4807502123
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534946`
Commit: `860aca60fd9f6eb7f7c254783ed08a92b165a27f`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- modctl

---

modctl
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/var/nix/builds/nix-20015-315899393/ in /nix/store/yaqbrib7rl9ymcbj28p2k8sgb84aaw4w-modctl-0.2.2...
/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh: line 39: 27742 Done                       find &quot;$dir&quot; -type f -not -path &#x27;*/.build-id/*&#x27; -print0
     27743 Segmentation fault: 11     | while IFS= read -r -d &#x27;&#x27; file; do
    if isELF &quot;$file&quot;; then
        printf &#x27;%s\0&#x27; &quot;$file&quot; 1&gt;&amp;3;
    else
        if isScript &quot;$file&quot;; then
            filename=${file##*/}; dir=${file%/*}; if [ -e &quot;$dir/.$filename-wrapped&quot; ]; then
                printf &#x27;%s\0&#x27; &quot;$file&quot; 1&gt;&amp;4;
            fi;
        fi;
    fi;
done
patching script interpreter paths in /nix/store/yaqbrib7rl9ymcbj28p2k8sgb84aaw4w-modctl-0.2.2
stripping (with command strip and flags -S) in  /nix/store/yaqbrib7rl9ymcbj28p2k8sgb84aaw4w-modctl-0.2.2/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }</pre>
