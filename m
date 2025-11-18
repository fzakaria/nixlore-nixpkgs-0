From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eb-garamond: disable ttfautohint's GUI
Date: Tue, 18 Nov 2025 23:25:24 +0000
Message-ID: <463023.c3549862107@nixpkgs.nixlore.dev>
In-Reply-To: <463023@nixpkgs.nixlore.dev>
References: <463023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463023#issuecomment-3549862107
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463023`
Commit: `5f5b7489a58c6aca6e4da0bc19a16ef50a0a80ae`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- eb-garamond

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eb-garamond

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- eb-garamond

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- eb-garamond

---

Error logs: `x86_64-linux`

eb-garamond
<pre>source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Makefile:43: warning: overriding recipe for target 'build'
Makefile:41: warning: ignoring old recipe for target 'build'
Generating	build/EBGaramond08-Regular.otf
/build/source/tools/makefont.py:43: SyntaxWarning: invalid escape sequence '\d'
  inferred_style = re.search('\d+-\w+', font_source_name).group(0)
Traceback (most recent call last):
  File "/build/source/tools/makefont.py", line 10, in <module>
    import fontforge
ModuleNotFoundError: No module named 'fontforge'
make: *** [Makefile:49: build/EBGaramond08-Regular.otf] Error 1</pre>

---

Error logs: `x86_64-darwin`

eb-garamond
<pre>@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2jq9gmysgwm5qh561dnrvnf25gddakjr-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Makefile:43: warning: overriding recipe for target 'build'
Makefile:41: warning: ignoring old recipe for target 'build'
Generating	build/EBGaramond08-Regular.otf
/nix/var/nix/builds/nix-build-eb-garamond-0.016.drv-0/source/tools/makefont.py:43: SyntaxWarning: invalid escape sequence '\d'
  inferred_style = re.search('\d+-\w+', font_source_name).group(0)
Traceback (most recent call last):
  File "/nix/var/nix/builds/nix-build-eb-garamond-0.016.drv-0/source/tools/makefont.py", line 10, in <module>
    import fontforge
ModuleNotFoundError: No module named 'fontforge'
make: *** [Makefile:49: build/EBGaramond08-Regular.otf] Error 1</pre>

---

Error logs: `aarch64-darwin`

eb-garamond
<pre>source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Makefile:43: warning: overriding recipe for target 'build'
Makefile:41: warning: ignoring old recipe for target 'build'
Generating	build/EBGaramond08-Regular.otf
/nix/var/nix/builds/nix-build-eb-garamond-0.016.drv-0/source/tools/makefont.py:43: SyntaxWarning: invalid escape sequence '\d'
  inferred_style = re.search('\d+-\w+', font_source_name).group(0)
Traceback (most recent call last):
  File "/nix/var/nix/builds/nix-build-eb-garamond-0.016.drv-0/source/tools/makefont.py", line 10, in <module>
    import fontforge
ModuleNotFoundError: No module named 'fontforge'
make: *** [Makefile:49: build/EBGaramond08-Regular.otf] Error 1</pre>
