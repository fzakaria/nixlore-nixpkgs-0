From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Mon, 03 Aug 2026 16:07:22 +0000
Message-ID: <545869.c5168819653@nixpkgs.nixlore.dev>
In-Reply-To: <545869@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#issuecomment-5168819653
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545869`
Commit: `f4a63abfbf4684e27d79944f14c3dd1a03fe8bf0`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- anki
- anki-sync-server
- ki
- mnemosyne

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- anki
- anki-sync-server
- ki
- mnemosyne

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- anki
- ki
- mnemosyne
- python313Packages.anki-mac-helper
- python314Packages.anki-mac-helper

  :white_check_mark: 1 package built:

- anki-sync-server

---

python313Packages.anki-mac-helper
<pre>Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-12938-22000285/ in /nix/store/8kc94mdshnig5mczmj8pdfv8knqp559s-python3.13-anki-mac-helper-26.08...
patching script interpreter paths in /nix/store/8kc94mdshnig5mczmj8pdfv8knqp559s-python3.13-anki-mac-helper-26.08
stripping (with command strip and flags -S) in  /nix/store/8kc94mdshnig5mczmj8pdfv8knqp559s-python3.13-anki-mac-helper-26.08/lib
checking for references to /nix/var/nix/builds/nix-12938-22000285/ in /nix/store/fkzv64i2g2y7nrrnhlbdpbnajznvs8s5-python3.13-anki-mac-helper-26.08-dist...
patching script interpreter paths in /nix/store/fkzv64i2g2y7nrrnhlbdpbnajznvs8s5-python3.13-anki-mac-helper-26.08-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: anki_mac_helper
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;anki-mac-helper&#x27; derivation has version &#x27;26.08&#x27; but .dist-info/METADATA specifies version &#x27;0.1.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.anki-mac-helper
<pre>Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-54520-2138553716/ in /nix/store/0fnq6wddz7ghd38arlf5bjam5fch1y2k-python3.14-anki-mac-helper-26.08...
patching script interpreter paths in /nix/store/0fnq6wddz7ghd38arlf5bjam5fch1y2k-python3.14-anki-mac-helper-26.08
stripping (with command strip and flags -S) in  /nix/store/0fnq6wddz7ghd38arlf5bjam5fch1y2k-python3.14-anki-mac-helper-26.08/lib
checking for references to /nix/var/nix/builds/nix-54520-2138553716/ in /nix/store/wl5h3b85qnisp2f476j1xcg80vnxrygm-python3.14-anki-mac-helper-26.08-dist...
patching script interpreter paths in /nix/store/wl5h3b85qnisp2f476j1xcg80vnxrygm-python3.14-anki-mac-helper-26.08-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: anki_mac_helper
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;anki-mac-helper&#x27; derivation has version &#x27;26.08&#x27; but .dist-info/METADATA specifies version &#x27;0.1.1&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
