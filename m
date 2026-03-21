From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 16:31:32 +0000
Message-ID: <501960.c4103676140@nixpkgs.nixlore.dev>
In-Reply-To: <501960@nixpkgs.nixlore.dev>
References: <501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501960#issuecomment-4103676140
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501960`
Commit: `0790c02eaffe4ddfbbfb5bb25d5cc1033a74b3ff`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- blowfish-tools
- hugo

---

Error logs: `x86_64-linux`

hugo
<pre>            FAIL: testscripts/commands/mod__hugodirectsum.txt:1: unexpected command failure

    --- FAIL: TestCommands/mod (0.08s)
        testscript.go:584: # Test the hugo mod commands. (0.076s)
            &gt; dostounix golden/vendor.txt
            &gt; dostounix golden/go.mod.testsubmod
            &gt; hugo mod graph
            [stderr]
            go: no module dependencies to download
            go: github.com/bep/empty-hugo-module@upgrade: module github.com/bep/empty-hugo-module: git ls-remote -q --end-of-options https://github.com/bep/empty-hugo-module in $WORK/hugocache/modules/filecache/modules/pkg/mod/cache/vcs/ff61a5b25b1734af8f64548a7c04d6f92ac2f179a2db8a5ea278d6a7157ebad7: exit status 128:
            	fatal: unable to access &#x27;https://github.com/bep/empty-hugo-module/&#x27;: Could not resolve host: github.com
            failed to load modules: failed to get [&quot;github.com/bep/empty-hugo-module@upgrade&quot;]: failed to execute &#x27;go [get github.com/bep/empty-hugo-module@upgrade]&#x27;: failed to execute binary &quot;go&quot; with args [get github.com/bep/empty-hugo-module@upgrade]: go: github.com/bep/empty-hugo-module@upgrade: module github.com/bep/empty-hugo-module: git ls-remote -q --end-of-options https://github.com/bep/empty-hugo-module in $WORK/hugocache/modules/filecache/modules/pkg/mod/cache/vcs/ff61a5b25b1734af8f64548a7c04d6f92ac2f179a2db8a5ea278d6a7157ebad7: exit status 128:
            	fatal: unable to access &#x27;https://github.com/bep/empty-hugo-module/&#x27;: Could not resolve host: github.com
             *errors.errorString
            [exit status 1]
            FAIL: testscripts/commands/mod.txt:6: unexpected command failure

FAIL
FAIL	github.com/gohugoio/hugo	0.507s
FAIL</pre>
