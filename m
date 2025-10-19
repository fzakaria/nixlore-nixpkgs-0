From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfreeze: 0-unstable-2025-07-08 -> 0.1.0-unstable-2025-10-27
Date: Sun, 19 Oct 2025 16:34:07 +0000
Message-ID: <453559.patch.2bded2175cd0@nixpkgs.nixlore.dev>
In-Reply-To: <453559@nixpkgs.nixlore.dev>
References: <453559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453559/commits/2bded2175cd067be9d9dfd18a2abea6803427b88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayfreeze/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
index fccb76affb6e..7a22abf0cb4e 100644
--- a/pkgs/by-name/wa/wayfreeze/package.nix
+++ b/pkgs/by-name/wa/wayfreeze/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "wayfreeze";
-  version = "0-unstable-2025-07-08";
+  version = "0.1.0-unstable-2025-10-27";
 
   src = fetchFromGitHub {
     owner = "Jappie3";
     repo = "wayfreeze";
-    rev = "dc41ae1662c4c760f3deba9f826ba605e99971cc";
-    hash = "sha256-dDncKClSsRfkQ27x67U2Mpdcc+nx28bNZughJKar+RU=";
+    rev = "074d7dcc615d80e0c9e245e67fac5f90156f5791";
+    hash = "sha256-fbH/jEoW8QdPgo06QJHbYeovqDi4Ku2hVDfDUp/5GU4=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
