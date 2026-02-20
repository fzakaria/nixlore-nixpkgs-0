From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.require: jailbreak
Date: Fri, 20 Feb 2026 13:18:44 +0000
Message-ID: <492360.c3934496726@nixpkgs.nixlore.dev>
In-Reply-To: <492360@nixpkgs.nixlore.dev>
References: <492360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492360#issuecomment-3934496726
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492360`
Commit: `6de6be775a1499c11cf5eec8789711459fc5c87c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.tintin
- haskellPackages.tintin.doc

  :white_check_mark: 3 packages built:

- haskell.package-list
- haskellPackages.require
- haskellPackages.require.doc

---

Error logs: `x86_64-linux`

haskellPackages.tintin
<pre>No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/xva1k28a3vq0lkzf9f6q43krfq1lnmgr-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.44 found on system at:
/nix/store/kbw2j1vag664b3sj3rjwz9v53cqx87sb-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/isva9q9zx3frx6hh6cnpihh1kd2bx6bk-gnutar-1.35/bin/tar
No uhc found
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Preprocessing library for tintin-1.10.1...
Building library for tintin-1.10.1...
dist/build/autogen/Paths_tintin.hs:1:1: error: [8;;https://errors.haskell.org/messages/GHC-28623GHC-286238;;]
    File name does not match module name:
    Saw     : ‘Main’
    Expected: ‘Paths_tintin’
  |
1 | {-# LANGUAGE CPP #-}
  | ^
</pre>
