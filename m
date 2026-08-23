From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cgal: add strictDeps and structuredAttrs
Date: Sun, 23 Aug 2026 23:25:37 +0000
Message-ID: <555893.patch.9fa1a69ef8d8@nixpkgs.nixlore.dev>
In-Reply-To: <555893@nixpkgs.nixlore.dev>
References: <555893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555893/commits/9fa1a69ef8d8b6dd896e278406df16be6fbf1a1f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgal/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cg/cgal/package.nix b/pkgs/by-name/cg/cgal/package.nix
index 606d37b70376..921d54861702 100644
--- a/pkgs/by-name/cg/cgal/package.nix
+++ b/pkgs/by-name/cg/cgal/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-+8MoFnRehxpcvetiRTF+nb8QrhqVewqx7bALT94Auo0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [ ./cgal_path.patch ];
 
   nativeBuildInputs = [ cmake ];
