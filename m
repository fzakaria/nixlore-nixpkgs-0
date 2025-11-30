From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzdoom: init at 4.14.3
Date: Sun, 30 Nov 2025 14:17:02 +0000
Message-ID: <466404.c3592589830@nixpkgs.nixlore.dev>
In-Reply-To: <466404@nixpkgs.nixlore.dev>
References: <466404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466404#issuecomment-3592589830
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466404`
Commit: [`8feeb0a94f93213fe63b7256f563ceddcd46badf`](https://github.com/NixOS/nixpkgs/commit/8feeb0a94f93213fe63b7256f563ceddcd46badf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8feeb0a94f93213fe63b7256f563ceddcd46badf..pull/466404/head))
Merge: [`a7480030d3cb9f0ef1bbdaa509e3004a6776beb2`](https://github.com/NixOS/nixpkgs/commit/a7480030d3cb9f0ef1bbdaa509e3004a6776beb2)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19799947412

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- uzdoom

---

Error logs: `x86_64-darwin`

uzdoom
<pre>Adding filter/strife/graphics/ss6f2.lmp         72.6% [ 32721/119288] Deflate
Adding filter/strife/graphics/ss6f3.lmp         63.3% [ 43771/119288] Deflate
Adding filter/strife/graphics/titlepic.lmp      87.5% [ 14861/119288] Deflate
Adding filter/strife/graphics/vellogo.lmp       73.0% [ 32174/119288] Deflate
Adding filter/strife/sprites/PNCHB0.lmp         56.4% [  5380/ 12341] Deflate
Adding filter/strife/sprites/PNCHC0.lmp         49.5% [  4305/  8521] Deflate
Adding filter/strife/sprites/WAVEA0.lmp         46.2% [ 13024/ 24191] Deflate
Adding filter/strife/sprites/WAVEB0.lmp         44.9% [ 12318/ 22376] Deflate
Adding filter/strife/sprites/WAVEC0.lmp         45.4% [ 11419/ 20932] Deflate
Adding filter/strife/sprites/WAVED0.lmp         44.7% [ 12444/ 22502] Deflate
Adding credits.txt                              50.4% [  1094/  2204] Deflate
Adding license.md                               36.4% [   301/   473] Deflate
/nix/build/nix-19377-2821063990/source/build/game_widescreen_gfx.pk3 contains 214 files (updated 214)
[862/862] cd /nix/build/nix-19377-2821063990/source/build/wadsrc_widepix &amp;&amp; /nix/store/i7c7r2g0zycvi7wh3rnw1dx3aglbvw2d-cmake-4.1.2/bin/cmake -E touch /nix/build/nix-19377-2821063990/source/build/tools/zipdir/zipdir
buildPhase completed in 8 minutes 38 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ln: failed to create symbolic link &#x27;/nix/store/mmcb337ha7g2bpkbfjr3nyvxycwbjddv-uzdoom-4.14.3/bin/uzdoom&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- uzdoom

---

Error logs: `aarch64-darwin`

uzdoom
<pre>Adding filter/strife/graphics/ss6f2.lmp         72.6% [ 32721/119288] Deflate
Adding filter/strife/graphics/ss6f3.lmp         63.3% [ 43771/119288] Deflate
Adding filter/strife/graphics/titlepic.lmp      87.5% [ 14861/119288] Deflate
Adding filter/strife/graphics/vellogo.lmp       73.0% [ 32174/119288] Deflate
Adding filter/strife/sprites/PNCHB0.lmp         56.4% [  5380/ 12341] Deflate
Adding filter/strife/sprites/PNCHC0.lmp         49.5% [  4305/  8521] Deflate
Adding filter/strife/sprites/WAVEA0.lmp         46.2% [ 13024/ 24191] Deflate
Adding filter/strife/sprites/WAVEB0.lmp         44.9% [ 12318/ 22376] Deflate
Adding filter/strife/sprites/WAVEC0.lmp         45.4% [ 11419/ 20932] Deflate
Adding filter/strife/sprites/WAVED0.lmp         44.7% [ 12444/ 22502] Deflate
Adding credits.txt                              50.4% [  1094/  2204] Deflate
Adding license.md                               36.4% [   301/   473] Deflate
/nix/build/nix-8940-3879623927/source/build/game_widescreen_gfx.pk3 contains 214 files (updated 214)
[819/819] cd /nix/build/nix-8940-3879623927/source/build/wadsrc_widepix &amp;&amp; /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/bin/cmake -E touch /nix/build/nix-8940-3879623927/source/build/tools/zipdir/zipdir
buildPhase completed in 4 minutes 21 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ln: failed to create symbolic link &#x27;/nix/store/431j0q818ri7pz1vc9p2i74h4rka3ih0-uzdoom-4.14.3/bin/uzdoom&#x27;: No such file or directory</pre>
