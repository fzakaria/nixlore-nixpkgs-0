From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlnj: 2026.1 -> 2026.2
Date: Sat, 15 Aug 2026 20:38:35 +0000
Message-ID: <553083.c5304130879@nixpkgs.nixlore.dev>
In-Reply-To: <553083@nixpkgs.nixlore.dev>
References: <553083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553083#issuecomment-5304130879
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553083`
Commit: `31653c1eb76ec7beb468e979c1827e243fdf4f25`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- celf

  :white_check_mark: 2 packages built:

- smlnj
- twelf

---

celf
<pre>TopLevelUtil.sml:9.1-9.29 Warning: definition not tracked by CM
TopLevelUtil.sml:10.1-10.34 Warning: definition not tracked by CM
TopLevelUtil.sml:11.1-13.53 Warning: definition not tracked by CM
TopLevelUtil.sml:14.1-14.27 Warning: definition not tracked by CM
TopLevelUtil.sml:15.1-15.29 Warning: definition not tracked by CM
TopLevelUtil.sml:20.1-20.55 Warning: definition not tracked by CM
[ml-ulex: parsing]
[ml-ulex: DFA gen]
 39 states in full DFA
[ml-ulex: SML gen]
celf.lex.sml:102.1 Error: syntax error: inserting  ASTERISK
sources.cm:28.1-28.9 Error: syntax error
6 shift/reduce conflicts
val it = false : bool
stdIn:21.31-21.44 Error: unbound structure: Main in path Main.celfMain
-
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: missing destination file operand after &#x27;/nix/store/1ldl6zg7fb7vcj4cbvs2awxfln5v86jv-celf-2.9.3-unstable-2013-07-25/bin/&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>
