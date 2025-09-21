From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: 0.2.38 -> 0.2.59
Date: Sun, 21 Sep 2025 23:34:36 +0000
Message-ID: <444777.c3316341762@nixpkgs.nixlore.dev>
In-Reply-To: <444777@nixpkgs.nixlore.dev>
References: <444777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444777#issuecomment-3316341762
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444777`
Commit: [`9797411a824fd08a12f53dc0074acd5019bc5e5a`](https://github.com/NixOS/nixpkgs/commit/9797411a824fd08a12f53dc0074acd5019bc5e5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9797411a824fd08a12f53dc0074acd5019bc5e5a..pull/444777/head))
Merge: [`109b0ab384d74844f907e83b37cd9f4f2f3a0f0b`](https://github.com/NixOS/nixpkgs/commit/109b0ab384d74844f907e83b37cd9f4f2f3a0f0b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17900320963

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kiro
- kiro-fhs

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kiro

---

Error logs: `x86_64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rrm462nkdp1xbynywzvma3zr963ixxzg-202509172055-Kiro-dmg-darwin-x64.dmg
do not know how to unpack source archive /nix/store/rrm462nkdp1xbynywzvma3zr963ixxzg-202509172055-Kiro-dmg-darwin-x64.dmg</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kiro

---

Error logs: `aarch64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dap6xsi2qn5kh65pzbi3gbabqwwcjlvz-202509172055-Kiro-dmg-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/dap6xsi2qn5kh65pzbi3gbabqwwcjlvz-202509172055-Kiro-dmg-darwin-arm64.dmg</pre>
