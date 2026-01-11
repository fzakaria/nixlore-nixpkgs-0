From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf-unstable: 1.8.1-unstable-2026-01-03 -> 1.8.1-unstable-2026-01-08
Date: Sun, 11 Jan 2026 19:31:04 +0000
Message-ID: <479116.patch.986767b5cfdd@nixpkgs.nixlore.dev>
In-Reply-To: <479116@nixpkgs.nixlore.dev>
References: <479116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479116/commits/986767b5cfdd4b9ee644c69f082c3bb0c1e9f128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 280fd8afd50bb02327d89a3b3c21e132817e9c4d)
---
 pkgs/by-name/di/direwolf-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index b99f92483fa3..87eaf85d5105 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -12,13 +12,13 @@
   inherit hamlibSupport gpsdSupport extraScripts;
 }).overrideAttrs
   (oldAttrs: {
-    version = "1.8.1-unstable-2026-01-03";
+    version = "1.8.1-unstable-2026-01-08";
 
     src = fetchFromGitHub {
       owner = "wb2osz";
       repo = "direwolf";
-      rev = "9aba4b386f841e5c9c9068a2259f7f5058a5dee5";
-      hash = "sha256-MHzPwx4N+LLETEZMQz4hmM+1qbwNJjHSISvTWROg+3o=";
+      rev = "041f396de0ab2111b9ccc07960f8f083a81f9ad0";
+      hash = "sha256-W0MTS4UgbtIybhEHXm2ie50TnkvRLc23WB0FR0FGT2s=";
     };
 
     # drop upstreamed cmake-4 patch
