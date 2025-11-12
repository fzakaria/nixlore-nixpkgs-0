From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autokuma: 1.0.0 -> 2.0.0
Date: Wed, 12 Nov 2025 21:21:20 +0000
Message-ID: <461047.patch.1bd86d4905bc@nixpkgs.nixlore.dev>
In-Reply-To: <461047@nixpkgs.nixlore.dev>
References: <461047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461047/commits/1bd86d4905bc70888df43e0ebe27db285783e0d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autokuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autokuma/package.nix b/pkgs/by-name/au/autokuma/package.nix
index ec80cb3f2db3..91ae57319a83 100644
--- a/pkgs/by-name/au/autokuma/package.nix
+++ b/pkgs/by-name/au/autokuma/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "autokuma";
-  version = "1.0.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "BigBoot";
     repo = "AutoKuma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o1W0ssR4cjzx9VWg3qS2RhJEe4y4Ez/Y+4yRgXs6q0Y=";
+    hash = "sha256-6w0bHw2mHkZZ3ar5jD+g29S5LjGSrEM+dgs1kN7Mpyk=";
   };
 
-  cargoHash = "sha256-nu37qOv34nZ4pkxX7mu4zoLJFZWw3QCPQDS7SMKhqVw=";
+  cargoHash = "sha256-KSoo4f9MddGLGD2x9U3zFDHYreaAaNpBks9Udnq4Pa4=";
 
   patches = [ ./no-doctest.patch ];
 
