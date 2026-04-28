From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gexiv2_0_16: init at 0.16.0
Date: Tue, 28 Apr 2026 19:48:39 +0000
Message-ID: <502190.c4338555793@nixpkgs.nixlore.dev>
In-Reply-To: <502190@nixpkgs.nixlore.dev>
References: <502190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502190#issuecomment-4338555793
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502190`
Commit: `097e028fe515a5e0b3f7239e3d27c6d61f733c10`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- gexiv2_0_16
- gexiv2_0_16.dev
- gexiv2_0_16.devdoc

---

Error logs: `x86_64-linux`

gexiv2_0_16
<pre>Program /nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/bin/glib-mkenums found: YES (/nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.86.3 (cached)
Program /nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/bin/glib-mkenums found: YES (/nix/store/kw0yjwbvw6arwgwaa3p8rz46qsgy4626-glib-2.86.3-dev/bin/glib-mkenums)
Program update-def-file.sh found: YES (/build/gexiv2-0.16.0/build-aux/update-def-file.sh)
Found pkg-config: YES (/nix/store/v7mjkia7ki79s5i24ldbzq1khalhgzk0-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gobject-introspection-1.0 found: YES 1.86.0
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/k4fqld0wqfws3ifkh9ypf6ihx4pd3853-gobject-introspection-1.86.0-dev/bin/g-ir-scanner found: YES (/nix/store/k4fqld0wqfws3ifkh9ypf6ihx4pd3853-gobject-introspection-1.86.0-dev/bin/g-ir-scanner)
Dependency gobject-introspection-1.0 found: YES 1.86.0 (cached)
Program /nix/store/k4fqld0wqfws3ifkh9ypf6ihx4pd3853-gobject-introspection-1.86.0-dev/bin/g-ir-compiler found: YES (/nix/store/k4fqld0wqfws3ifkh9ypf6ihx4pd3853-gobject-introspection-1.86.0-dev/bin/g-ir-compiler)
Program vapigen found: YES (/nix/store/zzm977f1z7nnqfjagx6hafb2qgd652cz-vala-0.56.18/bin/vapigen)
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Build-time dependency gi-docgen found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency gi-docgen
ERROR: Subproject gi-docgen is buildable: NO

meson.build:46:15: ERROR: Automatic wrap-based subproject downloading is disabled

A full log can be found at /build/gexiv2-0.16.0/build/meson-logs/meson-log.txt</pre>
