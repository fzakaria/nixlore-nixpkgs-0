From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Mon, 01 Jun 2026 07:54:49 +0000
Message-ID: <503377.c4590602930@nixpkgs.nixlore.dev>
In-Reply-To: <503377@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#issuecomment-4590602930
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing this!

(recordbox is an existing failure.)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503377`
Commit: `68241438a0197b948d14bbdfc6e8400e34841377`

---

### `x86_64-linux`

  :x: 1 package failed to build:

- recordbox

  :white_check_mark: 30 packages built:

- adapta-gtk-theme
- bazaar
- constrict
- fotema
- fractal
- gelly
- glycin-loaders
- glycin-thumbnailer
- gnome-browser-connector
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gst-thumbnailers
- highscore
- loupe
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- pantheon.elementary-session-settings
- phosh
- phosh-mobile-settings
- snapshot
- themechanger
- tokyonight-gtk-theme
- turntable
- valent
- vimix-gtk-themes

---

recordbox
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/92xbpagjkq9aan4idbdnzfqlbih6aqhw-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/recordbox-0.10.4-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux/setup: line 261: pushd: no other directory</pre>
