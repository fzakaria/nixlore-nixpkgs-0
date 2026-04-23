From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urweb: fix build with gcc15; migrate to by-name
Date: Thu, 23 Apr 2026 19:34:35 +0000
Message-ID: <512673.c4307302696@nixpkgs.nixlore.dev>
In-Reply-To: <512673@nixpkgs.nixlore.dev>
References: <512673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512673#issuecomment-4307302696
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512673`
Commit: [`5400e6227809beffcfe5c03d6958708316afc5e4`](https://github.com/NixOS/nixpkgs/commit/5400e6227809beffcfe5c03d6958708316afc5e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5400e6227809beffcfe5c03d6958708316afc5e4..pull/512673/head))
Merge: [`a24c263aba91bd7dceba1bc0980efdb4c4d9547a`](https://github.com/NixOS/nixpkgs/commit/a24c263aba91bd7dceba1bc0980efdb4c4d9547a)

Logs: https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/24824774633

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- urweb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- urweb

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- urweb

---

Error logs: `x86_64-darwin`

urweb
<pre>Undefined symbols for architecture x86_64:
  &quot;_uw_copy_client_data&quot;, referenced from:
      _uw_set_client_data in urweb.o
      _uw_login in urweb.o
  &quot;_uw_do_expunge&quot;, referenced from:
      _uw_expunge in urweb.o
  &quot;_uw_free_client_data&quot;, referenced from:
      _uw_free in urweb.o
  &quot;_uw_global_custom&quot;, referenced from:
      _uw_global_init in urweb.o
  &quot;_uw_init_client_data&quot;, referenced from:
      _uw_init in urweb.o
      _uw_login in urweb.o
  &quot;_uw_post_expunge&quot;, referenced from:
      _uw_expunge in urweb.o
ld: symbol(s) not found for architecture x86_64
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:479: liburweb.la] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6537-3775103967/urweb-20200209/src/c&#x27;
make: *** [Makefile:431: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- urweb

---

Error logs: `aarch64-darwin`

urweb
<pre>Undefined symbols for architecture arm64:
  &quot;_uw_copy_client_data&quot;, referenced from:
      _uw_set_client_data in urweb.o
      _uw_login in urweb.o
  &quot;_uw_do_expunge&quot;, referenced from:
      _uw_expunge in urweb.o
  &quot;_uw_free_client_data&quot;, referenced from:
      _uw_free in urweb.o
  &quot;_uw_global_custom&quot;, referenced from:
      _uw_global_init in urweb.o
  &quot;_uw_init_client_data&quot;, referenced from:
      _uw_init in urweb.o
      _uw_login in urweb.o
  &quot;_uw_post_expunge&quot;, referenced from:
      _uw_expunge in urweb.o
ld: symbol(s) not found for architecture arm64
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:479: liburweb.la] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5257-2084294753/urweb-20200209/src/c&#x27;
make: *** [Makefile:431: all-recursive] Error 1</pre>
