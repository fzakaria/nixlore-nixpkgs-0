From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.20.4 -> 0.22.2
Date: Thu, 03 Sep 2026 03:58:56 +0000
Message-ID: <559245.c5520122852@nixpkgs.nixlore.dev>
In-Reply-To: <559245@nixpkgs.nixlore.dev>
References: <559245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559245#issuecomment-5520122852
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559245`
Commit: `85d36d5a63f4fe0e32c9ccf763a3278bcfe71740`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- jogger
- recordbox

  :white_check_mark: 169 packages built:

- addwater
- adw-bluetooth
- adwsteamgtk
- ags
- alpaca
- amberol
- aurea
- bazaar
- biblioteca
- binary
- blanket
- blueprint-compiler
- bottles
- bottles-unwrapped
- cartero
- cartridges
- cassette
- cavalier
- chance
- chcase
- cine
- cinnamon-gsettings-overrides
- clapgrep
- cobang
- code-nautilus
- collision
- commit
- concessio
- confy
- constrict
- crosswords
- curtail
- daikhan
- decibels
- deja-dup
- denaro
- design
- devtoolbox
- dialect
- diebahn
- dippi
- door-knocker
- dosage-tracker
- dropbox-cli
- drum-machine
- dynamic-wallpaper
- eartag
- eiciel
- elastic
- eloquent
- embellish
- epiphany
- escambo
- exercise-timer
- eyedropper
- field-monitor
- file-roller
- flare-signal
- flowtime
- folio
- footage
- forge-sparks
- fractal
- fretboard
- gdm-settings
- geopard
- ghostty
- giara
- gnome-calculator
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-extension-manager
- gnome-feeds
- gnome-frog
- gnome-graphs
- gnome-maps
- gnome-solanum
- gnome-sudoku
- gnome-terminal
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gradia
- halftone
- health
- high-tide
- highscore
- highscore-unwrapped
- hydrapaper
- iconic
- identity
- ignition
- impression
- insync-nautilus
- iotas
- junction
- karere
- keypunch
- komikku
- konbucase
- learn6502
- lenspect
- letterpress
- lock
- memorado
- mendingwall
- mission-center
- morphosis
- multiplex
- musicus
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-with-extensions
- newsflash
- nocturne
- notify-client
- nucleus
- nxdumpclient
- overskride
- packet
- pantheon.epiphany
- pantheon.file-roller-contract
- papers
- parabolic
- passes
- phosh
- phosh-mobile-settings
- pinit
- pipeline
- pods
- pomodoro-gtk
- pwvucontrol
- quadrapassel
- raider
- reco
- refine
- reflection
- rewaita
- saldo
- serigy
- showtime
- slobdict
- speedtest
- spot
- stamp
- stockpile
- swaynotificationcenter
- swaysettings
- switcheroo
- tagger
- tangram
- televido
- textpieces
- themechanger
- ticketbooth
- turnon
- typewriter
- upscaler
- valuta
- video-trimmer
- warehouse
- wayfarer
- webfont-bundler
- whatip
- wildcard
- wordbook

---

jogger
<pre>     |  ^^^^^^^^
hint: Use [class@AlertDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcements.blp line 4 column 32:
   4 |template $VoiceAnnouncements : Adw.PreferencesWindow {
     |                               ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcement_triggers.blp line 16 column 39:
  16 |template $VoiceAnnouncementTriggers : Adw.PreferencesWindow {
     |                                      ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

[17/18] Generating data/jogger_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
FAILED: [code=101] src/jogger
/nix/store/3qgy8q2j64v2m9jy3a5jmssacbblhd4r-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/dv55qwamlq68hdiprg1v104ymwh1c27r-cargo-1.97.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/jogger src/jogger
ninja: build stopped: subcommand failed.</pre>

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
/nix/store/3qgy8q2j64v2m9jy3a5jmssacbblhd4r-coreutils-9.11/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/dv55qwamlq68hdiprg1v104ymwh1c27r-cargo-1.97.1/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release &amp;&amp; cp src/release/recordbox src/recordbox
ninja: build stopped: subcommand failed.</pre>
