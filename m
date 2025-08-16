From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy: make CFFI builds find libsqlite3
Date: Sat, 16 Aug 2025 20:47:23 +0000
Message-ID: <431707.c3193899713@nixpkgs.nixlore.dev>
In-Reply-To: <431707@nixpkgs.nixlore.dev>
References: <431707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431707#issuecomment-3193899713
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431707`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17010908506

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fbpanel
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 5 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---

Error logs: `x86_64-linux`

fbpanel
<pre>plugin.h:32:38: warning: 'struct _plugin_instance' declared inside parameter list will not be visible outside of this definition or declaration
   32 |     GtkWidget *(*edit_config)(struct _plugin_instance *this);
      |                                      ^~~~~~~~~~~~~~~~
plugin.c: In function 'plugin_start':
plugin.c:188:35: error: passing argument 1 of 'this->class->constructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  188 |     if (!this->class->constructor(this)) {
      |                                   ^~~~
      |                                   |
      |                                   plugin_instance * {aka struct _plugin_instance *}
plugin.c:188:35: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
plugin.c: In function 'plugin_stop':
plugin.c:202:29: error: passing argument 1 of 'this->class->destructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  202 |     this->class->destructor(this);
      |                             ^~~~
      |                             |
      |                             plugin_instance * {aka struct _plugin_instance *}
plugin.c:202:29: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
make[1]: *** [../.config/rules.mk:276: plugin.o] Error 1
make[1]: Leaving directory '/build/source/panel'
make: *** [.config/rules.mk:46: panel] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fbpanel
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 5 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---

Error logs: `aarch64-linux`

fbpanel
<pre>plugin.h:32:38: warning: 'struct _plugin_instance' declared inside parameter list will not be visible outside of this definition or declaration
   32 |     GtkWidget *(*edit_config)(struct _plugin_instance *this);
      |                                      ^~~~~~~~~~~~~~~~
plugin.c: In function 'plugin_start':
plugin.c:188:35: error: passing argument 1 of 'this->class->constructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  188 |     if (!this->class->constructor(this)) {
      |                                   ^~~~
      |                                   |
      |                                   plugin_instance * {aka struct _plugin_instance *}
plugin.c:188:35: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
plugin.c: In function 'plugin_stop':
plugin.c:202:29: error: passing argument 1 of 'this->class->destructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  202 |     this->class->destructor(this);
      |                             ^~~~
      |                             |
      |                             plugin_instance * {aka struct _plugin_instance *}
plugin.c:202:29: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
make[1]: *** [../.config/rules.mk:276: plugin.o] Error 1
make[1]: Leaving directory '/build/source/panel'
make: *** [.config/rules.mk:46: panel] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 5 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 5 packages built:

- cvs2svn
- cvs2svn.dist
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
