From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubeshark: 53.5.0 -> 53.6.0
Date: Sat, 24 Oct 2026 22:30:42 +0000
Message-ID: <578544.patch.723bbf13861f@nixpkgs.nixlore.dev>
In-Reply-To: <578544@nixpkgs.nixlore.dev>
References: <578544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578544/commits/723bbf13861febd6683dba803566228f7b5e4f0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeshark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubeshark/package.nix b/pkgs/by-name/ku/kubeshark/package.nix
index f47ef3e47b38..4b1546d9e4ea 100644
--- a/pkgs/by-name/ku/kubeshark/package.nix
+++ b/pkgs/by-name/ku/kubeshark/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubeshark";
-  version = "53.5.0";
+  version = "53.6.0";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "kubeshark";
     repo = "kubeshark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vw0CCjBqrftJBRDGZjiP3f0Smmh08LTz2YrT5QFJwus=";
+    hash = "sha256-2JF4tL4dyC0AcImhsF4ave9ZvI7YVM7g7wCVh5BI06g=";
   };
 
   vendorHash = "sha256-mJfjiVyKVGB410ned2E13i35mAN0XrPNERUa+MAzF58=";
