From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: 26.2.4 -> 26.2.5.2
Date: Thu, 26 Nov 2026 14:18:08 +0000
Message-ID: <593651.patch.b87f91a8769a@nixpkgs.nixlore.dev>
In-Reply-To: <593651@nixpkgs.nixlore.dev>
References: <593651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593651/commits/b87f91a8769a58f36dc3583f697bd5aac2adf71d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index e30da7326696..78b654c43715 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -19,7 +19,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dbeaver-bin";
-  version = "26.2.4";
+  version = "26.2.5.2";
 
   src =
     let
@@ -31,9 +31,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         aarch64-darwin = "macos-aarch64.dmg";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-oNzka7Ac0kR8LVE4ijnTzaesWJMPxVjr85RayluFk2A=";
-        aarch64-linux = "sha256-5k8rQmUJfAUB25FBI0ti+XnLFO2pk988WStwzBZvAcY=";
-        aarch64-darwin = "sha256-oaELJlXRSfQqlodMfnac7BcPySYy0E3Hk7qjmCXA6NM=";
+        x86_64-linux = "sha256-MVqwLm5LsJ1v5DqxVs6yLe8dB02RFVh5W9Luj9wPS2s=";
+        aarch64-linux = "sha256-HNktjMt0Yfznh9NSWLvyQQT1BZhxvvI1xkRaXj6oQ6o=";
+        aarch64-darwin = "sha256-hKpe3Of3iqfJusggSVaWjL3G4ZQgilZUE0zLxuKa9g4=";
       };
     in
     fetchurl {
