From: "Amir-Hossein-Azimi" <amhoaz111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] throne: 1.1.2 -> 1.1.6
Date: Tue, 09 Jun 2026 11:16:37 +0000
Message-ID: <529887.patch.781dca4772fb@nixpkgs.nixlore.dev>
In-Reply-To: <529887@nixpkgs.nixlore.dev>
References: <529887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529887/commits/781dca4772fbe4e3261802a3302bbb3e2725281c
X-GitHub-Login: Amir-Hossein-Azimi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index d0266acdfa56..7ae7926b8f06 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.1.2";
+  version = "1.1.6";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-gtbGKyEOTq+1IP7v4ZhVVohGQFlDtP7NbbhyFD2rCnA=";
+    hash = "sha256-qzQWUG4pAnNAtF/FmboNvj/XULCn+ww2ImG/d5DbR5w=";
   };
 
   strictDeps = true;
