From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tflint-plugins.tflint-ruleset-google: 0.40.0 -> 0.41.0
Date: Wed, 18 Nov 2026 09:31:54 +0000
Message-ID: <589846.patch.a89e64ca1288@nixpkgs.nixlore.dev>
In-Reply-To: <589846@nixpkgs.nixlore.dev>
References: <589846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589846/commits/a89e64ca12889c5304132a4caac1aaf7a5d526ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/tflint-plugins/tflint-ruleset-google.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix
index 6df1b1b1d81a..fbf8c8c3ff29 100644
--- a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix
+++ b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tflint-ruleset-google";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "terraform-linters";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-/O/Ganbn64gs9sM3UmVtZWLBzFA91bCS/+hDsLUi9jM=";
+    hash = "sha256-oGiRi7KR09KX2mMz6EYoudK0h7Prwh6hkm/6PaPbWg4=";
   };
 
-  vendorHash = "sha256-cWeVazeFPSuPqlwV5vvZbwk+Fjzmo+B4ju383NwF/mA=";
+  vendorHash = "sha256-s3mNw6aUf30BQ1f/Pm7kcIaYjuYKrknhOk6Ja0N/xWs=";
 
   # upstream Makefile also does a go test $(go list ./... | grep -v integration)
   preCheck = ''
