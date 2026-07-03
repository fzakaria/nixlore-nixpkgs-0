From: "Zeljko Bekcic" <zeljko.bekcic@iits-consulting.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zarf: 0.77.0 -> 0.80.0
Date: Fri, 03 Jul 2026 09:24:15 +0000
Message-ID: <538067.patch.f3425619d55e@nixpkgs.nixlore.dev>
In-Reply-To: <538067@nixpkgs.nixlore.dev>
References: <538067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538067/commits/f3425619d55ec6c178de4d20c6b5e23fcbe4594e
X-GitHub-Login: zeljkobekcic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 8c790fc36cc4..7f40f9ecbeec 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "zarf";
-  version = "0.77.0";
+  version = "0.80.0";
 
   src = fetchFromGitHub {
     owner = "zarf-dev";
     repo = "zarf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kVXJ0ByW/v68f65tmgsvvHnp5v9x4y4vq6Qnu5kA9ZQ=";
+    hash = "sha256-GvjjAlNmEmvZ7mknec9bpoVzCsf+xHmMm0uHi/P0/5g=";
   };
 
-  vendorHash = "sha256-xP0hXk6D/EzgxVYScOnET203ip390zgxIr5fAEj7wqI=";
+  vendorHash = "sha256-DLwN9cEVEnlb3S4wfJs90EfcsxgjIH/3rEiwqjcftGY=";
   proxyVendor = true;
 
   nativeBuildInputs = [
