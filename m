From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf-unstable: 1.8.1-unstable-2025-11-30 -> 1.8.1-unstable-2025-12-19
Date: Tue, 06 Jan 2026 09:05:08 +0000
Message-ID: <477387.patch.e5aa05bdf14c@nixpkgs.nixlore.dev>
In-Reply-To: <477387@nixpkgs.nixlore.dev>
References: <477387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477387/commits/e5aa05bdf14c25d6e6d99a06015e0a437397929a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e91fa5f815517b075ca4d0fa04504ca7ad415d02)
---
 pkgs/by-name/di/direwolf-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index e13ad6262ad4..697f30bdcedb 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -12,13 +12,13 @@
   inherit hamlibSupport gpsdSupport extraScripts;
 }).overrideAttrs
   (oldAttrs: {
-    version = "1.8.1-unstable-2025-11-30";
+    version = "1.8.1-unstable-2025-12-19";
 
     src = fetchFromGitHub {
       owner = "wb2osz";
       repo = "direwolf";
-      rev = "c8319fcc7b7d8311ed7b42537ec82650ec48275b";
-      hash = "sha256-yl6aogu9BsHEiUUdd+k031QoWQxTxGa/+qcNTF92J1s=";
+      rev = "1924999dbd24ce155aff69fec76cee35ad478bdd";
+      hash = "sha256-Q9mYeDQHaMNez1oQHaQTfjU/AxAKhpB98UcmaNujMjA=";
     };
 
     # drop upstreamed cmake-4 patch
