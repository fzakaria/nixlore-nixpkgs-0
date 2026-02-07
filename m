From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.14.0 -> 0.15.0
Date: Sat, 07 Feb 2026 02:36:25 +0000
Message-ID: <487740.c3863381451@nixpkgs.nixlore.dev>
In-Reply-To: <487740@nixpkgs.nixlore.dev>
References: <487740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487740#issuecomment-3863381451
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487740`
Commit: `965ad9cd84cec01d558581ba003a0cfa3b5cc578`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- waybar

---
### `aarch64-linux`

  :x: 1 package failed to build:

- waybar

---

Error logs: `x86_64-linux`

waybar
<pre>Run-time dependency libevdev found: YES 1.13.4
Run-time dependency libmpdclient found: YES 2.24
Run-time dependency xkbregistry found: YES 1.11.0
Run-time dependency jack found: YES 1.9.22
Run-time dependency wireplumber-0.5 found: YES 0.5.13
Run-time dependency libgps found: YES 3.27.5
Library sndio found: YES
Checking for function &quot;sioctl_open&quot; with dependency -lsndio: YES
Run-time dependency gtk-layer-shell-0 found: YES 0.10.0
Run-time dependency systemd found: YES 258
Computing int of &quot;__cpp_lib_chrono&quot; : 201907
Configuring waybar.service using configuration
Run-time dependency libcava found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libcava
ERROR: Subproject libcava is buildable: NO
Message: cava is not found. Building waybar without cava

meson.build:500:7: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

---

Error logs: `aarch64-linux`

waybar
<pre>Run-time dependency libevdev found: YES 1.13.4
Run-time dependency libmpdclient found: YES 2.24
Run-time dependency xkbregistry found: YES 1.11.0
Run-time dependency jack found: YES 1.9.22
Run-time dependency wireplumber-0.5 found: YES 0.5.13
Run-time dependency libgps found: YES 3.27.5
Library sndio found: YES
Checking for function &quot;sioctl_open&quot; with dependency -lsndio: YES
Run-time dependency gtk-layer-shell-0 found: YES 0.10.0
Run-time dependency systemd found: YES 258
Computing int of &quot;__cpp_lib_chrono&quot; : 201907
Configuring waybar.service using configuration
Run-time dependency libcava found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency libcava
ERROR: Subproject libcava is buildable: NO
Message: cava is not found. Building waybar without cava

meson.build:500:7: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
