From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certinfo-go: 0.1.55 -> 0.1.78
Date: Mon, 16 Nov 2026 23:00:17 +0000
Message-ID: <589219.patch.5687a1ab2dea@nixpkgs.nixlore.dev>
In-Reply-To: <589219@nixpkgs.nixlore.dev>
References: <589219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589219/commits/5687a1ab2deacb20f6593ddebbef4dbdabff97d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certinfo-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certinfo-go/package.nix b/pkgs/by-name/ce/certinfo-go/package.nix
index c53c48eb6673..6044cd140744 100644
--- a/pkgs/by-name/ce/certinfo-go/package.nix
+++ b/pkgs/by-name/ce/certinfo-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "certinfo-go";
-  version = "0.1.55";
+  version = "0.1.78";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "certinfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L7gX6GaNI2tqLf7diCBOXDWtP2bQJYI//ZKQ/76J+ZA=";
+    hash = "sha256-jN1dcFbl3c3pMLUwF75VJbEVAYuBv+NPhAFYokprg/4=";
   };
 
-  vendorHash = "sha256-SuQGgPT9ItoJPca6f8hsARwlpPwwb2avszZFBBp6LBA=";
+  vendorHash = "sha256-z3cXbjUJPiOAIXFN3B9Zuqg7D3brqqmFAzKctdcabEA=";
 
   ldflags = [
     "-s"
