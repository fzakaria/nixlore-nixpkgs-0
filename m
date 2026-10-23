From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hellwal: add maintainer evanwporter
Date: Fri, 23 Oct 2026 15:18:51 +0000
Message-ID: <577916.patch.642dd8c7a500@nixpkgs.nixlore.dev>
In-Reply-To: <577916@nixpkgs.nixlore.dev>
References: <577916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577916/commits/642dd8c7a500d6456ade06af7e15420be41cff3b
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hellwal/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hellwal/package.nix b/pkgs/by-name/he/hellwal/package.nix
index 695504e2c846..1d59143b3ef7 100644
--- a/pkgs/by-name/he/hellwal/package.nix
+++ b/pkgs/by-name/he/hellwal/package.nix
@@ -31,7 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ danihek ];
+    maintainers = with lib.maintainers; [
+      danihek
+      evanwporter
+    ];
     mainProgram = "hellwal";
   };
 })
