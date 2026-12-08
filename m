From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.tokr: fix build
Date: Tue, 08 Dec 2026 09:38:47 +0000
Message-ID: <599136.patch.7bb49a6bb56a@nixpkgs.nixlore.dev>
In-Reply-To: <599136@nixpkgs.nixlore.dev>
References: <599136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599136/commits/7bb49a6bb56aa03d85f2a53c198340c5747eeb67
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..f0ad5aa3f858 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1100,6 +1100,10 @@ let
       cargo
       rustc
     ];
+    tokr = with pkgs; [
+      cargo
+      rustc
+    ];
     tomledit = with pkgs; [
       cargo
       rustc
