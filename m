From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karing: 1.2.10.1306 -> 1.2.12.1500
Date: Mon, 05 Jan 2026 15:35:12 +0000
Message-ID: <477188.patch.d49af535917d@nixpkgs.nixlore.dev>
In-Reply-To: <477188@nixpkgs.nixlore.dev>
References: <477188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477188/commits/d49af535917d878699ef872aca43d06b632116f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karing/package.nix b/pkgs/by-name/ka/karing/package.nix
index fc9d0e8624bd..8a3a21527962 100644
--- a/pkgs/by-name/ka/karing/package.nix
+++ b/pkgs/by-name/ka/karing/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karing";
-  version = "1.2.10.1306";
+  version = "1.2.12.1500";
 
   src = fetchurl {
     url = "https://github.com/KaringX/karing/releases/download/v${finalAttrs.version}/karing_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-1mlXSe12M5ngRV+zmCzQ1r8K0DVAehWrDqL4673lgJ8=";
+    hash = "sha256-+xBqhOBgRp+PFb6sw9gLk6obPjew0O7qK0mJfcpfBRM=";
   };
 
   nativeBuildInputs = [
