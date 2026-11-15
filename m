From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruqola: 2.9.0 -> 2.9.1
Date: Sun, 15 Nov 2026 20:45:47 +0000
Message-ID: <588741.patch.5dd8c25dc084@nixpkgs.nixlore.dev>
In-Reply-To: <588741@nixpkgs.nixlore.dev>
References: <588741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588741/commits/5dd8c25dc08415f625d58855b5d03b162f900365
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruqola/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/ruqola/package.nix b/pkgs/by-name/ru/ruqola/package.nix
index a095812ad7e0..932d55db3f9c 100644
--- a/pkgs/by-name/ru/ruqola/package.nix
+++ b/pkgs/by-name/ru/ruqola/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ruqola";
-  version = "2.9.0";
+  version = "2.9.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "network";
     repo = "ruqola";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AW+zt7rNEAtipMnpb0W/517Udbb9m8RecpQ7p/9alo0=";
+    hash = "sha256-0vRJZHoga8sfSvd12WkRb99tq6sigZqXJXFfvtc47ps=";
   };
 
   nativeBuildInputs = [
