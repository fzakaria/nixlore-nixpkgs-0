From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: notonoto
Date: Tue, 08 Sep 2026 22:46:12 +0000
Message-ID: <561448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561448
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A notonoto

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343730745

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/mcqcip76lk48lbs2fh3g77qdm5bh8rad-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Copyright (c) 2000-2025. See AUTHORS for Contributors.
 License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
 with many parts BSD <http://fontforge.org/license.html>. Please read LICENSE.
 Version: 20251009
 Based on sources from 2025-10-09 00:00 UTC-D.
Core python package 'pkg_resources' not found: Cannot discover plugins
=== Generate Regular ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate Thin ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate ExtraLight ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate Light ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate Medium ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate SemiBold ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate Bold ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate ExtraBold ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
=== Generate Black ===
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The following table(s) in the font have been ignored by FontForge
  Ignoring 'STAT' style attributes table
The glyph named uni1D7E is mapped to U+A7B9.
But its name indicates it should be mapped to U+1D7E.
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph emptyset making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
Lookup subtable contains unused glyph uni00A0#1 making the whole subtable invalid
edit build/fontforge_NOTONOTO-ExtraLight-eng.ttf
Dropped cmap subtable from font '0':	format  6, platformID  1, platEncID  0
Dropped cmap subtable from font '1':	format  6, platformID  1, platEncID  0
Have non-identical duplicates to resolve for 'NOTONOTO ExtraLight' but no GSUB. Are duplicates intended?: {'uni00A0': 'uni00A0.1', 'uni02BB': 'uni02BB.1', 'uniFF5B': 'uniFF5B.1', 'uniFF5D': 'uniFF5D.1'}
Dumping "build/fonttools_NOTONOTO-ExtraLight_merged.ttf" to "build/fonttools_NOTONOTO-ExtraLight.ttx"...
Dumping 'OS/2' table...
Dumping 'post' table...
Dumping 'cmap' table...
Dumping "build/fontforge_NOTONOTO-ExtraLight-jp.ttf" to "build/fontforge_NOTONOTO-ExtraLight-jp.ttx"...
Dumping 'OS/2' table...
Dumping 'post' table...
Dumping 'cmap' table...
Compiling "build/fonttools_NOTONOTO-ExtraLight.ttx" to "build/fonttools_NOTONOTO-ExtraLight_os2_post.ttf"...
Parsing 'OS/2' table...
Parsing 'post' table...
Parsing 'cmap' table...
ERROR: Unhandled exception has occurred
Traceback (most recent call last):
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttx.py", line 464, in main
    process(jobs, options)
    ~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttx.py", line 446, in process
    action(input, output, options)
    ~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/misc/loggingTools.py", line 375, in wrapper
    return func(*args, **kwds)
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttx.py", line 345, in ttCompile
    ttf.save(output)
    ~~~~~~~~^^^^^^^^
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttLib/ttFont.py", line 364, in save
    writer_reordersTables = self._save(tmp)
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttLib/ttFont.py", line 419, in _save
    self._writeTable(tag, writer, done, tableCache)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttLib/ttFont.py", line 1246, in _writeTable
    tabledata = self.getTableData(tag)
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttLib/ttFont.py", line 1268, in getTableData
    return self.tables[tag].compile(self)
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/2bgq8l64bis3j5pvmfdw3mb093c67kx5-python3-3.14.7-env/lib/python3.14/site-packages/fontTools/ttLib/tables/_c_m_a_p.py", line 211, in compile
    raise ValueError(
    ...<2 lines>...
    )
ValueError: cmap subtables have duplicate (platformID, platEncID, language) entries, which the OpenType spec does not allow: {(0, 5, 255)}
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.49, NixOS, 26.11 (Zokor), 26.11.20260905.c043004`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/igrbwnqkyn9z88d3kvwhgfrwh6firl0w-source`

### Notify maintainers

@genga898

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561448
