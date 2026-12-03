From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracel-cli: 0.7.0 -> 0.7.1
Date: Thu, 03 Dec 2026 18:15:04 +0000
Message-ID: <597155.patch.3693ed75c6b8@nixpkgs.nixlore.dev>
In-Reply-To: <597155@nixpkgs.nixlore.dev>
References: <597155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597155/commits/3693ed75c6b848b834107a06551d399ec61d3ee2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracel-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tracel-cli/package.nix b/pkgs/by-name/tr/tracel-cli/package.nix
index 578f0eb52263..1b8482b03079 100644
--- a/pkgs/by-name/tr/tracel-cli/package.nix
+++ b/pkgs/by-name/tr/tracel-cli/package.nix
@@ -11,20 +11,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tracel-cli";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "tracel-ai";
     repo = "tracel-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j+qnzz0tUdOtJJ00f4yWJZ5EK6hMRTtFlQR6arnD1Oo=";
+    hash = "sha256-tDlPRIxqJRj7DkdjOdLpKyiAjmYChyEnH9R0yvda6Fw=";
   };
 
   __structuredAttrs = true;
 
   buildAndTestSubdir = "crates/tracel-cli";
 
-  cargoHash = "sha256-Pg7hPw2yx8o/ncbLg3ZgPzLbzhcb8ih74XCv227OWwc=";
+  cargoHash = "sha256-5xIQ0bTBs+M6G+1z1opC7cnI0qwNlbf8QHvUg/87a/o=";
 
   nativeBuildInputs = [
     pkg-config
