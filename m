From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.tinyimg: fixed build
Date: Wed, 27 May 2026 15:18:49 +0000
Message-ID: <524893.patch.0e04d691b804@nixpkgs.nixlore.dev>
In-Reply-To: <524893@nixpkgs.nixlore.dev>
References: <524893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524893/commits/0e04d691b804e5e33c56ab648438cc35409cd0fb
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index bfe0202d7a02..cdaa3ac191b9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -867,6 +867,10 @@ let
       cargo
       rustc
     ];
+    tinyimg = with pkgs; [
+      cargo
+      rustc
+    ];
     caugi = with pkgs; [
       cargo
       rustc
