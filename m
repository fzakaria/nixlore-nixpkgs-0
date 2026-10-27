From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazytrivy: 1.4.1 -> 1.4.2
Date: Tue, 27 Oct 2026 06:17:47 +0000
Message-ID: <579550.patch.7bb70b98a073@nixpkgs.nixlore.dev>
In-Reply-To: <579550@nixpkgs.nixlore.dev>
References: <579550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579550/commits/7bb70b98a073c6274946733473cb384de8b17647
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazytrivy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazytrivy/package.nix b/pkgs/by-name/la/lazytrivy/package.nix
index da5af6e914a5..2b7def586192 100644
--- a/pkgs/by-name/la/lazytrivy/package.nix
+++ b/pkgs/by-name/la/lazytrivy/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lazytrivy";
-  version = "1.4.1";
+  version = "1.4.2";
 
   env.GOEXPERIMENT = "jsonv2";
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "owenrumney";
     repo = "lazytrivy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0VWmsZKp0IEQ93AuMoYXN8pF0G3fwaP7Lzh3JsN2CtU=";
+    hash = "sha256-iuL/CTfBiIkbA4nFuDLrn8qZPG/24KNpc7BAiPf12XA=";
   };
 
-  vendorHash = "sha256-HKD7vpQAw3G4uMLUMhbv6tsFCOxfp62Phynun4HkFrg=";
+  vendorHash = "sha256-yKKwXivYiiUn2VJ+pHB2A43YWSmUjo31gy8YSvmiKUg=";
 
   ldflags = [
     "-s"
