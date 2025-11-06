From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curv: fix build with cmake4
Date: Thu, 06 Nov 2025 21:54:06 +0000
Message-ID: <459268.c3499532777@nixpkgs.nixlore.dev>
In-Reply-To: <459268@nixpkgs.nixlore.dev>
References: <459268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459268#issuecomment-3499532777
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459268`
Commit: [`eb011f3f0fbab8335d00b68588a2b01f56741989`](https://github.com/NixOS/nixpkgs/commit/eb011f3f0fbab8335d00b68588a2b01f56741989) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb011f3f0fbab8335d00b68588a2b01f56741989..pull/459268/head))
Merge: [`578623950a56d6ef970cb9c7e6ee2dc6b8a5a411`](https://github.com/NixOS/nixpkgs/commit/578623950a56d6ef970cb9c7e6ee2dc6b8a5a411)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19150691070

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- curv

---
### `aarch64-linux`

  :x: 1 package failed to build:

- curv

---

Error logs: `aarch64-linux`

curv
<pre>-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/lib/lattice2d.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/lib/noise.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/lib/shapes2d.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/lib/sketch.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/lib/tpms.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/lib/utilities.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/lib/web_colour.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib/curv/std.curv
-- Installing: /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/share/gtksourceview-3.0/language-specs/curv.lang
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20
shrinking /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/bin/curv
checking for references to /build/ in /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20...
patching script interpreter paths in /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20
stripping (with command strip and flags -S -p) in  /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/lib /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
++++ /nix/store/v510rclcrxfdlx03pgvy1biql1h0j8p4-curv-0.5-unstable-2025-01-20/bin/curv -x &#x27;2 + 2&#x27;
/nix/store/rcsp4mykd4d0cnxdcjh2qcn865ad793l-stdenv-linux/setup: line 1757: test: : integer expected</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
