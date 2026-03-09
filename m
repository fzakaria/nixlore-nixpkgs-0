From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fixup leftover pixmaps references
Date: Mon, 09 Mar 2026 20:26:28 +0000
Message-ID: <498325.c4026692577@nixpkgs.nixlore.dev>
In-Reply-To: <498325@nixpkgs.nixlore.dev>
References: <498325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498325#issuecomment-4026692577
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498325`
Commit: `a13b526709a3d426ec31b4878b211844d074b499`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- filen-desktop
- gpsprune

---

Error logs: `aarch64-darwin`

filen-desktop
<pre>  run `npm fund` for details

found 0 vulnerabilities
Finished npmInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
desktopToDarwinBundle: using scalable icon scalable for size 16
desktopToDarwinBundle: using scalable icon scalable for size 16@2
desktopToDarwinBundle: using scalable icon scalable for size 32
desktopToDarwinBundle: using scalable icon scalable for size 32@2
desktopToDarwinBundle: using scalable icon scalable for size 128
desktopToDarwinBundle: using scalable icon scalable for size 128@2
desktopToDarwinBundle: using scalable icon scalable for size 256
desktopToDarwinBundle: using scalable icon scalable for size 256@2
desktopToDarwinBundle: using scalable icon scalable for size 512
desktopToDarwinBundle: using scalable icon scalable for size 512@2
Warning: no icons were found. Creating an empty icon for filen-desktop.icns.
checking for references to /nix/var/nix/builds/nix-build-filen-desktop-3.0.47.drv-0/b/ in /nix/store/q8dnrlx6ljnsf7casychg3x0y2h0x0ik-filen-desktop-3.0.47...
patching script interpreter paths in /nix/store/q8dnrlx6ljnsf7casychg3x0y2h0x0ik-filen-desktop-3.0.47
cp: target &#x27;Desktop.app/Contents/Resources/filen-desktop.icns&#x27;: No such file or directory</pre>

gpsprune
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/store/nssnpv7ghq4f1fdm41q304dmak5aanjv-stdenv-darwin/setup: line 1778: /nix/store/a93ar48vsxgf4d9fz6hiqc5d9wby3yfp-gpsprune-25/share/icons/hicolor/64x64/apps/gpsprune.png: No such file or directory</pre>
