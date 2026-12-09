From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttyplot: 1.7.6 -> 1.9.1
Date: Wed, 09 Dec 2026 13:20:24 +0000
Message-ID: <599828.patch.02c82e091f81@nixpkgs.nixlore.dev>
In-Reply-To: <599828@nixpkgs.nixlore.dev>
References: <599828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599828/commits/02c82e091f811c591fea3c4742949b3a8ff33962
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttyplot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/ttyplot/package.nix b/pkgs/by-name/tt/ttyplot/package.nix
index 5fe7887fc918..1ad50464bf83 100644
--- a/pkgs/by-name/tt/ttyplot/package.nix
+++ b/pkgs/by-name/tt/ttyplot/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ttyplot";
-  version = "1.7.6";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "tenox7";
     repo = "ttyplot";
     rev = finalAttrs.version;
-    hash = "sha256-ez8++rn6tfx2M2FDEU5a0Td0HPC2Ra9dCY1gKesDtbQ=";
+    hash = "sha256-MNbuyDkqehHAgeEVamdnJqqM/AZDIrZuosVO03yJ508=";
   };
 
   nativeBuildInputs = [
