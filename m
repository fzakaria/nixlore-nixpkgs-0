From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use pname and version in fetchCargoVendor cargoDeps
Date: Wed, 12 Aug 2026 13:59:34 +0000
Message-ID: <551872.c5267826582@nixpkgs.nixlore.dev>
In-Reply-To: <551872@nixpkgs.nixlore.dev>
References: <551872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551872#issuecomment-5267826582
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551872`
Commit: `48bad6fefb8217ee96d5c247cfd88a7a0d79c6bc`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ladybird

  :x: 1 package failed to build:

- hime

  :white_check_mark: 67 packages built:

- atuin-desktop
- authentik
- blivet-gui
- chance
- chewing-editor
- clapgrep
- delineate
- drawpile
- drawpile-server-headless
- fcitx5-chewing
- field-monitor
- fractal
- geopard
- git-cinnabar
- glitchtip
- ibus-engines.chewing
- insulator2
- key-rack
- kime
- krunvm
- libchewing
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- loupe
- maliit-keyboard
- pdns-recursor
- python313Packages.aioautomower
- python313Packages.blivet
- python313Packages.bugwarrior
- python313Packages.bx-py-utils
- python313Packages.copykitten
- python313Packages.django-vcache
- python313Packages.gcal-sync
- python313Packages.ical
- python313Packages.jaraco-abode
- python313Packages.pdoc
- python313Packages.pdoc-pyo3-sample-library
- python313Packages.pycambia
- python313Packages.pyrainbird
- python313Packages.python-kadmin-rs
- python314Packages.aioautomower
- python314Packages.blivet
- python314Packages.bugwarrior
- python314Packages.bx-py-utils
- python314Packages.copykitten
- python314Packages.django-vcache
- python314Packages.gcal-sync
- python314Packages.ical
- python314Packages.jaraco-abode
- python314Packages.pdoc
- python314Packages.pdoc-pyo3-sample-library
- python314Packages.pycambia
- python314Packages.pyrainbird
- python314Packages.python-kadmin-rs
- smoked-salmon
- stratisd
- taskwarrior3
- tests.home-assistant-components.abode
- tests.home-assistant-components.google
- tests.home-assistant-components.husqvarna_automower
- tests.home-assistant-components.local_calendar
- tests.home-assistant-components.local_todo
- tests.home-assistant-components.rainbird
- tests.home-assistant-components.remote_calendar
- tsukimi

---

hime
<pre>   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                   ^~~~~~~~~~~
tray-double.c:131:51: error: initialization of &#x27;void (*)(GtkCheckMenuItem *, void *)&#x27; {aka &#x27;void (*)(struct _GtkCheckMenuItem *, void *)&#x27;} from incompatible pointer type &#x27;void (*)(void)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  131 |     {N_ (&quot;Simp. to Trad. conversion tool&quot;), NULL, cb_sim2trad},
      |                                                   ^~~~~~~~~~~
tray-double.c:131:51: note: (near initialization for &#x27;mitems_state[2].cb&#x27;)
tray-double.c:65:51: note: &#x27;cb_sim2trad&#x27; declared here
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                                   ^~~~~~~~~~~
tray-double.c: In function &#x27;cb_sim2trad&#x27;:
tray-double.c:41:5: warning: ignoring return value of &#x27;system&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   41 |     system (HIME_BIN_DIR &quot;/hime-sim2trad &amp;&quot;);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tray-double.c: In function &#x27;cb_trad2sim&#x27;:
tray-double.c:45:5: warning: ignoring return value of &#x27;system&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   45 |     system (HIME_BIN_DIR &quot;/hime-trad2sim &amp;&quot;);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:193: tray-double.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:20: all] Error 1</pre>
