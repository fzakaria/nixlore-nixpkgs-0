From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mnamer: adopt
Date: Sun, 27 Sep 2026 14:16:02 +0000
Message-ID: <567513.patch.05f389cc07ac@nixpkgs.nixlore.dev>
In-Reply-To: <567513@nixpkgs.nixlore.dev>
References: <567513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567513/commits/05f389cc07ac3f75d7d873577f1b341963fe9a3d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mnamer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
index 55af2881cf3d..b0cbc2925692 100644
--- a/pkgs/by-name/mn/mnamer/package.nix
+++ b/pkgs/by-name/mn/mnamer/package.nix
@@ -50,6 +50,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Intelligent and highly configurable media organization utility";
     mainProgram = "mnamer";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.quantenzitrone ];
   };
 })
