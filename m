From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] witr: 0.3.4 -> 0.4.0
Date: Sun, 06 Dec 2026 12:36:53 +0000
Message-ID: <598298.patch.b3aa328194c2@nixpkgs.nixlore.dev>
In-Reply-To: <598298@nixpkgs.nixlore.dev>
References: <598298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598298/commits/b3aa328194c2f7efaa9672922c8d2f7764e0201a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/witr/package.nix b/pkgs/by-name/wi/witr/package.nix
index a3d6596e5aa2..cb7881a05013 100644
--- a/pkgs/by-name/wi/witr/package.nix
+++ b/pkgs/by-name/wi/witr/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "witr";
-  version = "0.3.4";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "pranshuparmar";
     repo = "witr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gvR8d3lMxdPw0IXLvFVJKfr0VdIlVTY80LOoOo+Welo=";
+    hash = "sha256-QWavAUfjVAQnD7ld5piS9iNd+J5r9lFLcsKdBc7bysc=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
