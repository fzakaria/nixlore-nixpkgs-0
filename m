From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome: 50.2 -> 50.3
Date: Sat, 18 Jul 2026 23:04:32 +0000
Message-ID: <543345.c5013272347@nixpkgs.nixlore.dev>
In-Reply-To: <543345@nixpkgs.nixlore.dev>
References: <543345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5013272347
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

recordbox is an existing failure, see https://github.com/NixOS/nixpkgs/issues/540999.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543345 --additional-package nixosTests.gnome-extensions --additional-package nixosTests.gnome`
Commit: `d43473666e6119e057b1d32262ac64b6f26bcfba`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- recordbox

  :white_check_mark: 2 tests built:

- nixosTests.gnome
- nixosTests.gnome-extensions

  :white_check_mark: 98 packages built:

- adapta-gtk-theme
- adriconf
- arc-theme
- atkmm_2_36
- ayu-theme-gtk
- bazaar
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cheese
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- constrict
- dropbox-cli
- dune3d
- eiciel
- equilux-theme
- file-roller
- fotema
- fractal
- gelly
- gexiv2_0_16
- glibmm_2_68
- glycin-loaders
- glycin-thumbnailer
- gnome-browser-connector
- gnome-contacts
- gnome-control-center
- gnome-music
- gnome-photos
- gnome-remote-desktop
- gnome-robots
- gnome-session
- gnome-shell
- gnome-system-monitor
- gnome-terminal
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnote
- grilo-plugins
- gst-thumbnailers
- gtkmm4
- highscore
- highscore-unwrapped
- identity
- insync-nautilus
- komikku
- libglycin
- libglycin-gtk4
- lifeograph
- localsearch
- lounge-gtk-theme
- loupe
- marble-shell-theme
- materia-theme
- materia-theme-transparent
- matrix-gtk-theme
- mm-common
- mojave-gtk-theme
- mutter
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-with-extensions
- newsflash
- pangomm_2_48
- pantheon.elementary-session-settings
- pantheon.file-roller-contract
- papers
- pavucontrol
- phoc
- phosh
- phosh-mobile-settings
- progress-tracker
- shortwave
- shotwell
- snapshot
- syshud
- sysmenu
- syspower
- themechanger
- tokyonight-gtk-theme
- totem
- transmission_4-gtk
- turntable
- valent
- vimix-gtk-themes

---

recordbox
<pre>
warning: type `LyricsSaveDestination` is more private than the item `edit_dialog::LyricEditDialog::ask_for_save_options::{anon_assoc#0}`
   --&gt; src/lyrics/edit_dialog.rs:131:45
    |
131 |     async fn ask_for_save_options(&amp;self) -&gt; Option&lt;LyricsSaveDestination&gt; {
    |                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ opaque type `edit_dialog::LyricEditDialog::ask_for_save_options::{anon_assoc#0}` is reachable at visibility `pub(in crate::lyrics)`
    |
note: but type `LyricsSaveDestination` is only usable at visibility `pub(self)`
   --&gt; src/lyrics/edit_dialog.rs:10:1
    |
 10 | enum LyricsSaveDestination {
    | ^^^^^^^^^^^^^^^^^^^^^^^^^^
    = note: `#[warn(private_bounds)]` on by default

For more information about this error, try `rustc --explain E0446`.
warning: `recordbox` (bin &quot;recordbox&quot;) generated 1 warning
error: could not compile `recordbox` (bin &quot;recordbox&quot;) due to 1 previous error; 1 warning emitted
FAILED: [code=101] src/recordbox
/nix/store/cp7wjv1pl4wapfk48svvizxd089v9h0a-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/wjqh444sdwagpwyw25wdhk9rxl77rn6c-cargo-1.96.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/recordbox src/recordbox
ninja: build stopped: subcommand failed.</pre>
