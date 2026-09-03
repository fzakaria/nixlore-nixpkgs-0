From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gexiv2_0_10: enable structuredAttrs and strictDeps
Date: Thu, 03 Sep 2026 22:34:47 +0000
Message-ID: <559679.patch.b05af18973e6@nixpkgs.nixlore.dev>
In-Reply-To: <559679@nixpkgs.nixlore.dev>
References: <559679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559679/commits/b05af18973e604439a3a7dabc0dfe4a261f2d478
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gexiv2_0_10/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/gexiv2_0_10/package.nix b/pkgs/by-name/ge/gexiv2_0_10/package.nix
index 70e8991d54bd..23579adef8af 100644
--- a/pkgs/by-name/ge/gexiv2_0_10/package.nix
+++ b/pkgs/by-name/ge/gexiv2_0_10/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
   pname = "gexiv2";
   version = "0.14.6";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
