From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lifeograph: 3.1.3 -> 3.1.4
Date: Tue, 28 Jul 2026 13:13:30 +0000
Message-ID: <546684.patch.d400de477130@nixpkgs.nixlore.dev>
In-Reply-To: <546684@nixpkgs.nixlore.dev>
References: <546684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546684/commits/d400de4771307da5dd7ebe4e4e51058f2e8caae2
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifeograph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
index f93c092cc214..8577473d575e 100644
--- a/pkgs/by-name/li/lifeograph/package.nix
+++ b/pkgs/by-name/li/lifeograph/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lifeograph";
-  version = "3.1.3";
+  version = "3.1.4";
 
   src = fetchFromGitLab {
     owner = "bilheps";
     repo = "lifeograph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EliJ77EoPDE78UNtfsyeQRMB1VlBuh70KblZYgcz1mU=";
+    hash = "sha256-Tsvuc6s8D45WKCTWSqRBIVu1zOjx43edBlAw/TLOGV0=";
   };
 
   nativeBuildInputs = [
