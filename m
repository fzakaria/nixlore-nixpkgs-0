From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: 0.16.8 -> 0.16.11
Date: Sun, 03 May 2026 10:57:19 +0000
Message-ID: <516077.c4366000038@nixpkgs.nixlore.dev>
In-Reply-To: <516077@nixpkgs.nixlore.dev>
References: <516077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516077#issuecomment-4366000038
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516077`
Commit: [`86ba75641e21eefb0b9b81a05c66a321951b3a65`](https://github.com/NixOS/nixpkgs/commit/86ba75641e21eefb0b9b81a05c66a321951b3a65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86ba75641e21eefb0b9b81a05c66a321951b3a65..pull/516077/head))
Merge: [`ee3511ce7149ce15b43a14fa64e887a086ca0688`](https://github.com/NixOS/nixpkgs/commit/ee3511ce7149ce15b43a14fa64e887a086ca0688)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/25277022551

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rtorrent
- rtorrent.man

  :white_check_mark: 1 package built:

- libtorrent-rakshasa

---

Error logs: `x86_64-linux`

rtorrent
<pre> /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/mkdir -p &#x27;/nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11/share/rtorrent/lua&#x27;
 /nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/install -c -m 644  lua/rtorrent.lua &#x27;/nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11/share/rtorrent/lua&#x27;
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: Leaving directory &#x27;/build/source&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11
shrinking /nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11/bin/rtorrent
checking for references to /build/ in /nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11...
patching script interpreter paths in /nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11
stripping (with command strip and flags -S -p) in  /nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ynxs2a7qz7zwiqar9sfby3xgkscnk0rd-rtorrent-0.16.11-man
checking for references to /build/ in /nix/store/ynxs2a7qz7zwiqar9sfby3xgkscnk0rd-rtorrent-0.16.11-man...
gzipping man pages under /nix/store/ynxs2a7qz7zwiqar9sfby3xgkscnk0rd-rtorrent-0.16.11-man/share/man/
patching script interpreter paths in /nix/store/ynxs2a7qz7zwiqar9sfby3xgkscnk0rd-rtorrent-0.16.11-man
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.16.11 in the output of the command /nix/store/zvh9q16if5vj4ijfymqsvpdd8aq7jhwi-rtorrent-0.16.11/bin/rtorrent -h
rtorrent: caughtN7torrent11input_errorE : Could not find home directory, HOME environment variable not set.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- rtorrent
- rtorrent.man

  :white_check_mark: 1 package built:

- libtorrent-rakshasa

---

Error logs: `aarch64-linux`

rtorrent
<pre> /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/mkdir -p &#x27;/nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11/share/rtorrent/lua&#x27;
 /nix/store/xs45f7342j015kywha1dc0asbvvw1xfw-coreutils-9.10/bin/install -c -m 644  lua/rtorrent.lua &#x27;/nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11/share/rtorrent/lua&#x27;
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: Leaving directory &#x27;/build/source&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11
shrinking /nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11/bin/rtorrent
checking for references to /build/ in /nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11...
patching script interpreter paths in /nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11
stripping (with command strip and flags -S -p) in  /nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/cagq6m91g6qpq3l19fcg96qs6s70y6kx-rtorrent-0.16.11-man
checking for references to /build/ in /nix/store/cagq6m91g6qpq3l19fcg96qs6s70y6kx-rtorrent-0.16.11-man...
gzipping man pages under /nix/store/cagq6m91g6qpq3l19fcg96qs6s70y6kx-rtorrent-0.16.11-man/share/man/
patching script interpreter paths in /nix/store/cagq6m91g6qpq3l19fcg96qs6s70y6kx-rtorrent-0.16.11-man
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.16.11 in the output of the command /nix/store/vcicd0vpqfd46pi1by6i189khrqnx4sv-rtorrent-0.16.11/bin/rtorrent -h
rtorrent: caughtN7torrent11input_errorE : Could not find home directory, HOME environment variable not set.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rtorrent
- rtorrent.man

  :white_check_mark: 1 package built:

- libtorrent-rakshasa

---

Error logs: `x86_64-darwin`

rtorrent
<pre>make[2]: Entering directory &#x27;/nix/build/nix-77294-2173130648/source&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
 /nix/store/imxdgy6dqqmhb3mzzxg14zkfxx9vc1w0-coreutils-9.10/bin/mkdir -p &#x27;/nix/store/df6gi9m7qp21lv5x98ijq2lbm387x1cm-rtorrent-0.16.11/share/rtorrent&#x27;
 /nix/store/imxdgy6dqqmhb3mzzxg14zkfxx9vc1w0-coreutils-9.10/bin/mkdir -p &#x27;/nix/store/df6gi9m7qp21lv5x98ijq2lbm387x1cm-rtorrent-0.16.11/share/rtorrent/lua&#x27;
 /nix/store/imxdgy6dqqmhb3mzzxg14zkfxx9vc1w0-coreutils-9.10/bin/install -c -m 644  lua/rtorrent.lua &#x27;/nix/store/df6gi9m7qp21lv5x98ijq2lbm387x1cm-rtorrent-0.16.11/share/rtorrent/lua&#x27;
make[2]: Leaving directory &#x27;/nix/build/nix-77294-2173130648/source&#x27;
make[1]: Leaving directory &#x27;/nix/build/nix-77294-2173130648/source&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-77294-2173130648/ in /nix/store/df6gi9m7qp21lv5x98ijq2lbm387x1cm-rtorrent-0.16.11...
patching script interpreter paths in /nix/store/df6gi9m7qp21lv5x98ijq2lbm387x1cm-rtorrent-0.16.11
stripping (with command strip and flags -S) in  /nix/store/df6gi9m7qp21lv5x98ijq2lbm387x1cm-rtorrent-0.16.11/bin
checking for references to /nix/build/nix-77294-2173130648/ in /nix/store/aznvdlncar6c7fj1x1hsyqykxshi11z5-rtorrent-0.16.11-man...
gzipping man pages under /nix/store/aznvdlncar6c7fj1x1hsyqykxshi11z5-rtorrent-0.16.11-man/share/man/
patching script interpreter paths in /nix/store/aznvdlncar6c7fj1x1hsyqykxshi11z5-rtorrent-0.16.11-man
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.16.11 in the output of the command /nix/store/df6gi9m7qp21lv5x98ijq2lbm387x1cm-rtorrent-0.16.11/bin/rtorrent -h
rtorrent: caughtN7torrent11input_errorE : Could not find home directory, HOME environment variable not set.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rtorrent
- rtorrent.man

  :white_check_mark: 1 package built:

- libtorrent-rakshasa

---

Error logs: `aarch64-darwin`

rtorrent
<pre>make[2]: Entering directory &#x27;/nix/build/nix-3956-1890289921/source&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
 /nix/store/nixxlz2dfdwmy6r8da5sas4nrnj7sq3z-coreutils-9.10/bin/mkdir -p &#x27;/nix/store/3ql7q7qzw87p1bx29n0ydsf5m1pj4lkb-rtorrent-0.16.11/share/rtorrent&#x27;
 /nix/store/nixxlz2dfdwmy6r8da5sas4nrnj7sq3z-coreutils-9.10/bin/mkdir -p &#x27;/nix/store/3ql7q7qzw87p1bx29n0ydsf5m1pj4lkb-rtorrent-0.16.11/share/rtorrent/lua&#x27;
 /nix/store/nixxlz2dfdwmy6r8da5sas4nrnj7sq3z-coreutils-9.10/bin/install -c -m 644  lua/rtorrent.lua &#x27;/nix/store/3ql7q7qzw87p1bx29n0ydsf5m1pj4lkb-rtorrent-0.16.11/share/rtorrent/lua&#x27;
make[2]: Leaving directory &#x27;/nix/build/nix-3956-1890289921/source&#x27;
make[1]: Leaving directory &#x27;/nix/build/nix-3956-1890289921/source&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-3956-1890289921/ in /nix/store/3ql7q7qzw87p1bx29n0ydsf5m1pj4lkb-rtorrent-0.16.11...
patching script interpreter paths in /nix/store/3ql7q7qzw87p1bx29n0ydsf5m1pj4lkb-rtorrent-0.16.11
stripping (with command strip and flags -S) in  /nix/store/3ql7q7qzw87p1bx29n0ydsf5m1pj4lkb-rtorrent-0.16.11/bin
checking for references to /nix/build/nix-3956-1890289921/ in /nix/store/7hyvs7167l4np5vaf73ikc84cm6fc7c7-rtorrent-0.16.11-man...
gzipping man pages under /nix/store/7hyvs7167l4np5vaf73ikc84cm6fc7c7-rtorrent-0.16.11-man/share/man/
patching script interpreter paths in /nix/store/7hyvs7167l4np5vaf73ikc84cm6fc7c7-rtorrent-0.16.11-man
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.16.11 in the output of the command /nix/store/3ql7q7qzw87p1bx29n0ydsf5m1pj4lkb-rtorrent-0.16.11/bin/rtorrent -h
rtorrent: caughtN7torrent11input_errorE : Could not find home directory, HOME environment variable not set.</pre>
