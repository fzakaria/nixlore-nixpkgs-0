From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazysql: modernize
Date: Sun, 04 Oct 2026 03:54:58 +0000
Message-ID: <570040.c5976323002@nixpkgs.nixlore.dev>
In-Reply-To: <570040@nixpkgs.nixlore.dev>
References: <570040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570040#issuecomment-5976323002
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570040 --tests`
Commit: `a5748d56b6ec43a81a6ab73abce37ae82ae773aa`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- lazysql

---

lazysql
<pre>ok  	github.com/jorgerojas26/lazysql/helpers/logger	0.003s
ok  	github.com/jorgerojas26/lazysql/internal	0.004s
ok  	github.com/jorgerojas26/lazysql/internal/benchmarks	0.494s
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9
shrinking /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9/bin/lazysql
shrinking /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9/bin/lazysql-benchmark
checking for references to /build/ in /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9...
patching script interpreter paths in /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9
stripping (with command strip and flags -S -p) in /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.5.9 in the output of the command /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9/bin/lazysql --version
2026/10/04 03:54:57 Error getting default config file: neither $XDG_CONFIG_HOME nor $HOME are defined
Did not find version 0.5.9 in the output of the command /nix/store/zgkdhd2b6yvzz3jry93kplxsy4issfrm-lazysql-0.5.9/bin/lazysql --help
2026/10/04 03:54:57 Error getting default config file: neither $XDG_CONFIG_HOME nor $HOME are defined</pre>
