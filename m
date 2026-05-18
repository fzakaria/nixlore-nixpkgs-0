From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackql: 0.10.426 -> 0.10.591
Date: Mon, 18 May 2026 04:00:14 +0000
Message-ID: <521431.patch.d847ec2f0398@nixpkgs.nixlore.dev>
In-Reply-To: <521431@nixpkgs.nixlore.dev>
References: <521431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521431/commits/d847ec2f0398f71ccd6b4256e08ec71c9eb0a489
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
index 68d0d8fbc3e3..b7364839738c 100644
--- a/pkgs/by-name/st/stackql/package.nix
+++ b/pkgs/by-name/st/stackql/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "stackql";
-  version = "0.10.426";
+  version = "0.10.591";
 
   src = fetchFromGitHub {
     owner = "stackql";
     repo = "stackql";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-P/TvqCN2nM8j+41bc1bYCN4sYwkhPlNmsoNuYYNI2Mw=";
+    hash = "sha256-TRM51eHcnC/JTWa16Pt0cAroKaLMCzD+VTAF11/5Tqw=";
   };
 
-  vendorHash = "sha256-go1i5xFt3AE+K37+uZz9sjjsgD521fZ7/nPu26531Q8=";
+  vendorHash = "sha256-LARf6NheOtq/omqK4t8j2IpPwQrIFG6QHOGsAmJGy5w=";
 
   ldflags = [
     "-s"
