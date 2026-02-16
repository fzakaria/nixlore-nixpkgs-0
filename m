From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfmixtool: 1.2.1 -> 1.2.2
Date: Mon, 16 Feb 2026 00:57:23 +0000
Message-ID: <490890.patch.b1abae774489@nixpkgs.nixlore.dev>
In-Reply-To: <490890@nixpkgs.nixlore.dev>
References: <490890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490890/commits/b1abae774489f5929d4a6dfae737e9755236a1cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfmixtool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfmixtool/package.nix b/pkgs/by-name/pd/pdfmixtool/package.nix
index e8efb967babb..b04dc0153d2c 100644
--- a/pkgs/by-name/pd/pdfmixtool/package.nix
+++ b/pkgs/by-name/pd/pdfmixtool/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdfmixtool";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitLab {
     owner = "scarpetta";
     repo = "pdfmixtool";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UuRTMLlUIyo2RF+XjI229kkE67ybmllIy98p97PjWCE=";
+    hash = "sha256-+omL0WNU34BcWbsfK3FXfhp0DVWjm9Vb5OVjRCoT/IA=";
   };
 
   nativeBuildInputs = [
