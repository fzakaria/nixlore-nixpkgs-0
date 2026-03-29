From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: fix build with clang21
Date: Sun, 29 Mar 2026 19:53:04 +0000
Message-ID: <499396.c4150968692@nixpkgs.nixlore.dev>
In-Reply-To: <499396@nixpkgs.nixlore.dev>
References: <499396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499396#issuecomment-4150968692
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499396`
Commit: `ddee8f43307fe69d1491f8e65a7de3ff17cc7cbf`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist

  :x: 4 packages failed to build:

- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-unstable-with-fonts.man
- lilypond-unstable.man

  :white_check_mark: 14 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- kakounePlugins.rep
- lilypond
- lilypond-with-fonts
- lilypond-with-fonts.man
- lilypond.man
- nixpkgs-manual
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- python314Packages.jianpu-ly
- python314Packages.jianpu-ly.dist

---

Error logs: `aarch64-darwin`

lilypond-unstable
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ilnn4qp4j7wnjkavlg3wqxnxr9h2c3hv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/11nxwj9h61w205xd6aac7qpb84cc8h45-fix-clang-21-build.patch
patching file lily/include/smobs.hh
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file lily/include/smobs.hh.rej</pre>
