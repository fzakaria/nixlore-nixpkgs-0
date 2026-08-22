From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iortcw_sp: add strictDeps and structuredAttrs
Date: Sat, 22 Aug 2026 13:41:16 +0000
Message-ID: <555400.patch.cc766dae0e65@nixpkgs.nixlore.dev>
In-Reply-To: <555400@nixpkgs.nixlore.dev>
References: <555400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555400/commits/cc766dae0e6597aaaa4bbd2cf6a138395a5ec5f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iortcw/sp.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/io/iortcw/sp.nix b/pkgs/by-name/io/iortcw/sp.nix
index 9600990da0d7..434850443189 100644
--- a/pkgs/by-name/io/iortcw/sp.nix
+++ b/pkgs/by-name/io/iortcw/sp.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3F8JAEuPydufXqeOGwYCX0M8pEVRyFZAu2TUFxZ+vDw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Constexpr is a reserved keyword since C++11 that can't be overwritten. Replacing constexpr with
   # const_expr is necessary in this case for the build to function.
   postPatch = ''
