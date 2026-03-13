From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlog: 0.48.0 -> 0.49.1
Date: Fri, 13 Mar 2026 19:15:49 +0000
Message-ID: <499647.patch.d72788cd8abf@nixpkgs.nixlore.dev>
In-Reply-To: <499647@nixpkgs.nixlore.dev>
References: <499647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499647/commits/d72788cd8abfc8df8abeb8f89dec0232b0cb066b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlog/package.nix b/pkgs/by-name/ql/qlog/package.nix
index a33c4f16fcb1..051e7cc572a3 100644
--- a/pkgs/by-name/ql/qlog/package.nix
+++ b/pkgs/by-name/ql/qlog/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qlog";
-  version = "0.48.0";
+  version = "0.49.1";
 
   src = fetchFromGitHub {
     owner = "foldynl";
     repo = "QLog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Grsrh+WDobWC+zRFYP3xtfGp0VIyTt6XhTMs0+s9qh4=";
+    hash = "sha256-/ekQRWzzdnqbWC3POYHyKsebzqaK/tC96OE4Oa5Pexk=";
     fetchSubmodules = true;
   };
 
