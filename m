From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] send: 3.5.1 -> 3.5.2
Date: Wed, 09 Dec 2026 23:37:30 +0000
Message-ID: <600095.patch.727ca5606a11@nixpkgs.nixlore.dev>
In-Reply-To: <600095@nixpkgs.nixlore.dev>
References: <600095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600095/commits/727ca5606a11041db6b49186be30ec42f6fa2d5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/send/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
index 4eb5d82dea4e..14eed714b005 100644
--- a/pkgs/by-name/se/send/package.nix
+++ b/pkgs/by-name/se/send/package.nix
@@ -15,17 +15,17 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "send";
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchFromGitLab {
     owner = "timvisee";
     repo = "send";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fAvhivzjjE8Jxu5o8AaqvyUzJbguWkGcLv5qvVkFFug=";
+    hash = "sha256-2i06QdmKpHl9qE5SKsfDMwHnmykVip2tXctyRL+OIHQ=";
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-mbHBXYkr3cZo0V60ixemNccPp8FAHlzrT+SXvmwykRY=";
+  npmDepsHash = "sha256-ALU9wP7xUbi16vMoP86VKwoPKTk7TxztYmlqnWTKw4A=";
 
   nativeBuildInputs = [
     esbuild
