From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: 28.1.0 -> 28.2.0
Date: Sun, 18 Oct 2026 20:31:31 +0000
Message-ID: <575742.patch.b4464f5e4313@nixpkgs.nixlore.dev>
In-Reply-To: <575742@nixpkgs.nixlore.dev>
References: <575742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575742/commits/b4464f5e431394f24be4d458bb94a3fbe0842747
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index 714509bd61b8..b2ae69200ce1 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -53,7 +53,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "gitea";
-  version = "28.1.0";
+  version = "28.2.0";
 
   outputs = [
     "out"
@@ -64,12 +64,12 @@ buildGo127Module (finalAttrs: {
     owner = "go-gitea";
     repo = "gitea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5lJ1ZpQViTOkw8XGwnCjMsKFFcsbnPhR0HyRZjTRQPU=";
+    hash = "sha256-gCS27gw/zNYVlcbwBiAtqM5JGVOTzbk3LoTd+p+EzKM=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-Khz02FbO01nKwhFfEgAwCRw5YsGS4hW9vl1JJGDS7fs=";
+  vendorHash = "sha256-AXEzpW4nPXu0D5exmUwBYoe5Fb1PHFWSSvnwz7VSQos=";
 
   postPatch = ''
     substituteInPlace modules/setting/server.go \
