From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] sdl3-image: 3.4.8 -> 3.4.10
Date: Thu, 03 Dec 2026 15:44:33 +0000
Message-ID: <596756.c7383656449@nixpkgs.nixlore.dev>
In-Reply-To: <596756@nixpkgs.nixlore.dev>
References: <596756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596756#issuecomment-7383656449
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596756`
Commit: `a17b7db13c81be3707f35ff5bf4c22cbdf4d8a33`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- katawa-shoujo-re-engineered

  :white_check_mark: 60 packages built:

- amiberry
- brutespray
- crowbar
- crowbar.dist
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- hypseus-singe
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- lincity-ng
- manga-cli
- medusa
- medusa.man
- phosh
- phosh-mobile-settings
- phrog
- pragtical
- pulse-visualizer
- python313Packages.pysdl3
- python313Packages.pysdl3.dist
- python314Packages.pysdl3
- python314Packages.pysdl3.dist
- remmina
- renpy
- renpyMinimal
- sdl3-image
- sdl3-image.dev
- sdl3-image.lib
- tauon
- tauon.dist
- wesnoth-devel
- weston
- winboat
- x11docker
- xemu
- xemu.debug
- xwayland-run
- xwayland-run.man
- zathura (zathuraPkgs.zathuraWrapper, zathura_mupdf)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_core.bin
- zathuraPkgs.zathura_core.dev
- zathuraPkgs.zathura_core.man
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps
- zathura_poppler

---

Error logs: `x86_64-linux`

katawa-shoujo-re-engineered
<pre>unpacking source archive /nix/store/087xcdma54s1lqqcl6wgi7jx1zkhz69n-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Traceback (most recent call last):
  File &quot;renpy/savetoken.py&quot;, line 358, in init
  File &quot;renpy/savetoken.py&quot;, line 313, in init_tokens
  File &quot;renpy/savetoken.py&quot;, line 217, in create_token
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/homeless-shelter/.renpy/tokens/security_keys.txt&#x27;

File &quot;game/tl/it/script-a2-shizune.rpy&quot;, line 9255: could not parse string
    new &quot;Ti aiuterò a portarla.&quot;, {&quot;background&quot;:Frame(&quot;vfx/cardboard.jpg&quot;,0,0, tile=True)}
                                                                                         ^</pre>
