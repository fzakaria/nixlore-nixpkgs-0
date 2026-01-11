From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 4.2.0 -> 4.3.0
Date: Sun, 11 Jan 2026 19:00:48 +0000
Message-ID: <479009.c3735444663@nixpkgs.nixlore.dev>
In-Reply-To: <479009@nixpkgs.nixlore.dev>
References: <479009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479009#issuecomment-3735444663
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479009`
Commit: `c660bdb273d267699199f4071fdcd322629280f1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- freecad
- python314Packages.ifcopenshell

  :white_check_mark: 72 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- glasgow
- glasgow.dist
- home-assistant-component-tests.fints
- pretix
- pretix-banktool
- pretix-banktool.dist
- pretix.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.ifcopenshell
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- sbom4files (python313Packages.sbom4files)
- sbom4files.dist (python313Packages.sbom4files.dist)
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.fints
- python314Packages.fints.dist
- python314Packages.lib4sbom
- python314Packages.lib4sbom.dist
- python314Packages.lib4vex
- python314Packages.lib4vex.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.reqif
- python314Packages.reqif.dist
- python314Packages.sbom2dot
- python314Packages.sbom2dot.dist
- python314Packages.sbom4files
- python314Packages.sbom4files.dist
- python314Packages.sepaxml
- python314Packages.sepaxml.dist
- python314Packages.xmlschema
- python314Packages.xmlschema.dist
- saldo
- sbom4python
- sbom4python.dist
- sby
- strictdoc
- strictdoc.dist

---

Error logs: `x86_64-linux`

freecad
<pre>shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib/libDriverUNV.so
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib/SketcherGui.so
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib/_PartDesign.so
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib/libDriverSTL.so
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib/libDriver.so
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib/libStdMeshers.so
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib/libMEFISTO2.so
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/bin/.FreeCAD-wrapped
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/bin/.FreeCADCmd-wrapped
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/bin/FreeCADCmd
shrinking /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/bin/FreeCAD
checking for references to /build/ in /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2...
patching script interpreter paths in /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2
stripping (with command strip and flags -S -p) in  /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/lib /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/bin
making symlink relative: /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/share/doc
making symlink relative: /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/bin/freecadcmd
making symlink relative: /nix/store/q4igg3fvpjm0g6bh82ngabrqcdi4spki-freecad-1.0.2/bin/freecad
Running phase: postPatchMkspecs
Read from remote host gottlob: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>
