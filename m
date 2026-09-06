From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bandcamp-async-api: 0.2.2 -> 0.2.4
Date: Sun, 06 Sep 2026 17:45:57 +0000
Message-ID: <560621.patch.8ab6a9e173a2@nixpkgs.nixlore.dev>
In-Reply-To: <560621@nixpkgs.nixlore.dev>
References: <560621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560621/commits/8ab6a9e173a2e4539b5ad82a0611aa2fc1820682
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/bandcamp-async-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bandcamp-async-api/default.nix b/pkgs/development/python-modules/bandcamp-async-api/default.nix
index c3cc1b22eb26..cc4f6f8e76e8 100644
--- a/pkgs/development/python-modules/bandcamp-async-api/default.nix
+++ b/pkgs/development/python-modules/bandcamp-async-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bandcamp-async-api";
-  version = "0.2.2";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ALERTua";
     repo = "bandcamp_async_api";
     tag = finalAttrs.version;
-    hash = "sha256-pL1V3xAcI48cgddf0tmE+djGI7sagGAI3w0Qu7/O8pI=";
+    hash = "sha256-Ui72fKzsDbDPISP4jDnkU7xZ8QhvrA0v2lhx6WNx87Y=";
   };
 
   build-system = [
