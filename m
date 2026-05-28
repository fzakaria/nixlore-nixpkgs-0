From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.10.3 -> 0.12.0
Date: Thu, 28 May 2026 11:49:00 +0000
Message-ID: <522113.c4563694152@nixpkgs.nixlore.dev>
In-Reply-To: <522113@nixpkgs.nixlore.dev>
References: <522113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522113#issuecomment-4563694152
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522113`
Commit: [`79c301646b1bb6606d9812c0d95789eba3c73499`](https://github.com/NixOS/nixpkgs/commit/79c301646b1bb6606d9812c0d95789eba3c73499) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79c301646b1bb6606d9812c0d95789eba3c73499..pull/522113/head))
Merge: [`8b263724b03a8743cbc5e5a0a9e90223325f3b34`](https://github.com/NixOS/nixpkgs/commit/8b263724b03a8743cbc5e5a0a9e90223325f3b34)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/26571944665

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hime

  :white_check_mark: 10 packages built:

- chewing-editor
- fcitx5-chewing
- ibus-engines.chewing
- libchewing
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- maliit-keyboard

---

Error logs: `x86_64-linux`

hime
<pre>   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                   ^~~~~~~~~~~
tray-double.c:131:51: error: initialization of &#x27;void (*)(GtkCheckMenuItem *, void *)&#x27; {aka &#x27;void (*)(struct _GtkCheckMenuItem *, void *)&#x27;} from incompatible pointer type &#x27;void (*)(void)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  131 |     {N_ (&quot;Simp. to Trad. conversion tool&quot;), NULL, cb_sim2trad},
      |                                                   ^~~~~~~~~~~
tray-double.c:131:51: note: (near initialization for &#x27;mitems_state[2].cb&#x27;)
tray-double.c:65:51: note: &#x27;cb_sim2trad&#x27; declared here
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                                   ^~~~~~~~~~~
tray-double.c: In function &#x27;cb_sim2trad&#x27;:
tray-double.c:41:5: warning: ignoring return value of &#x27;system&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   41 |     system (HIME_BIN_DIR &quot;/hime-sim2trad &amp;&quot;);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tray-double.c: In function &#x27;cb_trad2sim&#x27;:
tray-double.c:45:5: warning: ignoring return value of &#x27;system&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   45 |     system (HIME_BIN_DIR &quot;/hime-trad2sim &amp;&quot;);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:193: tray-double.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:20: all] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hime

  :white_check_mark: 10 packages built:

- chewing-editor
- fcitx5-chewing
- ibus-engines.chewing
- libchewing
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- maliit-keyboard

---

Error logs: `aarch64-linux`

hime
<pre>   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                   ^~~~~~~~~~~
tray-double.c:131:51: error: initialization of &#x27;void (*)(GtkCheckMenuItem *, void *)&#x27; {aka &#x27;void (*)(struct _GtkCheckMenuItem *, void *)&#x27;} from incompatible pointer type &#x27;void (*)(void)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  131 |     {N_ (&quot;Simp. to Trad. conversion tool&quot;), NULL, cb_sim2trad},
      |                                                   ^~~~~~~~~~~
tray-double.c:131:51: note: (near initialization for &#x27;mitems_state[2].cb&#x27;)
tray-double.c:65:51: note: &#x27;cb_sim2trad&#x27; declared here
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                                   ^~~~~~~~~~~
tray-double.c: In function &#x27;cb_sim2trad&#x27;:
tray-double.c:41:5: warning: ignoring return value of &#x27;system&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   41 |     system (HIME_BIN_DIR &quot;/hime-sim2trad &amp;&quot;);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tray-double.c: In function &#x27;cb_trad2sim&#x27;:
tray-double.c:45:5: warning: ignoring return value of &#x27;system&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   45 |     system (HIME_BIN_DIR &quot;/hime-trad2sim &amp;&quot;);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:193: tray-double.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:20: all] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libchewing

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libchewing
