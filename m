From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: 2025-final -> 2026.20261101
Date: Mon, 02 Nov 2026 22:43:02 +0000
Message-ID: <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
In-Reply-To: <582441@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441/commits/d84912bf2bcb50153eb874029203aa0303a57304
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-5.5
---
 lib/licenses/licenses.nix                     |     5 +
 .../python-modules/manim/default.nix          |     1 -
 .../python-modules/manimgl/default.nix        |     1 -
 pkgs/test/texlive/default.nix                 |     5 +
 pkgs/tools/typesetting/tex/texlive/bin.nix    |    67 +-
 .../tools/typesetting/tex/texlive/default.nix |    49 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  |  8258 ++++---
 .../typesetting/tex/texlive/patch-scripts.sed |    24 +-
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |     3 +
 .../tex/texlive/tlpdb-overrides.nix           |    37 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 20154 +++++++++-------
 pkgs/top-level/aliases.nix                    |     1 +
 pkgs/top-level/all-packages.nix               |     1 -
 13 files changed, 16234 insertions(+), 12372 deletions(-)

[nixlore: this patch is 3453133 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/patch-scripts.sed b/pkgs/tools/typesetting/tex/texlive/patch-scripts.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d84912bf2bcb50153eb874029203aa0303a57304.patch
