From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intune-portal: 1.2609.5-resolute -> 1.2610.8-resolute
Date: Sat, 21 Nov 2026 18:29:27 +0000
Message-ID: <591403.patch.4f5a2ab2d6c5@nixpkgs.nixlore.dev>
In-Reply-To: <591403@nixpkgs.nixlore.dev>
References: <591403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591403/commits/4f5a2ab2d6c51cfd3a8fc50ce410dec87fa4579d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intune-portal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index 4fd1eef8dc37..92e9c8f10af0 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -24,11 +24,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "intune-portal";
-  version = "1.2609.5-resolute";
+  version = "1.2610.8-resolute";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/26.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-dFAX1MR8t17NQxR+sOpl1lYIxwnaTimnA8ZoHBrzq3Y=";
+    hash = "sha256-CHTZXZsyrhDM5MzeNr9R3GjvRJ/t+hBDEdhoeiksM7Y=";
   };
 
   nativeBuildInputs = [ dpkg ];
