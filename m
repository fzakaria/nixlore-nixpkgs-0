From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2026-01-10 -> 0.1-unstable-2026-02-23
Date: Tue, 24 Feb 2026 14:40:16 +0000
Message-ID: <493683.patch.960f0d6ac0b1@nixpkgs.nixlore.dev>
In-Reply-To: <493683@nixpkgs.nixlore.dev>
References: <493683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493683/commits/960f0d6ac0b1cdbb21b10b2971cb41a36bbe6b79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 0d94cb0cb28b..04fa27f45781 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2026-01-10";
+  version = "0.1-unstable-2026-02-23";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "2e0754f2f2ca815bc6d4050c9e8c2bc188bd1581";
-    hash = "sha256-pq11cqDLlQIv8WLmlV4weZogYXInWB1QxJEBzGx7CPQ=";
+    rev = "728c8c75d770632244ac387307286344c2144cd3";
+    hash = "sha256-HIMOj9eWElHe/AozrM8prGNShV3gJEb8Zhd0irzELew=";
   };
 
   nativeBuildInputs = [
