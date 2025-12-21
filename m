From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silice: 0-unstable-2025-07-03 -> 0-unstable-2025-10-02
Date: Sun, 21 Dec 2025 23:00:00 +0000
Message-ID: <473108.patch.4151ec491b4c@nixpkgs.nixlore.dev>
In-Reply-To: <473108@nixpkgs.nixlore.dev>
References: <473108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473108/commits/4151ec491b4c8e0f5c96f42224539d48e79bc234
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silice/package.nix b/pkgs/by-name/si/silice/package.nix
index eda8ada65570..0e50623c659d 100644
--- a/pkgs/by-name/si/silice/package.nix
+++ b/pkgs/by-name/si/silice/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "silice";
-  version = "0-unstable-2025-07-03";
+  version = "0-unstable-2025-10-02";
 
   src = fetchFromGitHub {
     owner = "sylefeb";
     repo = "silice";
-    rev = "656632ec300f8be3636cfd9bca5be954fc9c9120";
-    hash = "sha256-0awHQrGm4ggWE9+69ova1cXAaesaMNihbzpgAytRTks=";
+    rev = "73bebc454ef36cf447a99b5c50409af171675279";
+    hash = "sha256-GsIOs41wUjq1IYZcrASMEHAvS2/vJeJRK7I/cqSgzYY=";
     fetchSubmodules = true;
   };
 
