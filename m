From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itsycal: 0.15.6 -> 0.15.7
Date: Wed, 05 Nov 2025 21:44:14 +0000
Message-ID: <458955.patch.af9d194d61f0@nixpkgs.nixlore.dev>
In-Reply-To: <458955@nixpkgs.nixlore.dev>
References: <458955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458955/commits/af9d194d61f02cbb44ce097d2898cf0afe33a85e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea8eccdc196221f2199506dc05b575ed8f54190b)
---
 pkgs/by-name/it/itsycal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
index 14895c9b1a68..5e8852ce40b7 100644
--- a/pkgs/by-name/it/itsycal/package.nix
+++ b/pkgs/by-name/it/itsycal/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "itsycal";
-  version = "0.15.6";
+  version = "0.15.7";
 
   src = fetchzip {
     url = "https://itsycal.s3.amazonaws.com/Itsycal-${finalAttrs.version}.zip";
-    hash = "sha256-e1h81Lsi9mC/3HfUbCk9JkLztGZSVRG6NeQb9voPDk0=";
+    hash = "sha256-0JQ7fZ0cZM8DnAODZQKzUQEHQGhkNvV+0NY10Ef7MEw=";
   };
 
   installPhase = ''
