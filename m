From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sculpin: 3.3.1 -> 3.3.2
Date: Fri, 30 Oct 2026 13:29:08 +0000
Message-ID: <580982.patch.ac5b606a5c01@nixpkgs.nixlore.dev>
In-Reply-To: <580982@nixpkgs.nixlore.dev>
References: <580982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580982/commits/ac5b606a5c016645d00a5c06394ccf250f90a14a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sculpin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sculpin/package.nix b/pkgs/by-name/sc/sculpin/package.nix
index 90adca3eab5d..97ed11482669 100644
--- a/pkgs/by-name/sc/sculpin/package.nix
+++ b/pkgs/by-name/sc/sculpin/package.nix
@@ -8,16 +8,16 @@ php.buildComposerProject2 rec {
   __structuredAttrs = true;
 
   pname = "sculpin";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "sculpin";
     repo = "sculpin";
     tag = version;
-    hash = "sha256-WoLqLe6UGzlDTRNpB75O2CT31EZkpHQZ6vPQIK/K/8Q=";
+    hash = "sha256-r7dCw8C5ia5TzMajfdBQ15yBXh+jbBPViSQQknuH+Qs=";
   };
 
-  vendorHash = "sha256-y2W4GZNC7atxHkboNVWd2CWPDqWU2XIyWGC5Q47QqQs=";
+  vendorHash = "sha256-mUtZbSwqywbdIe2J3VksqV3az8WJSMDv2nMNZQL+y08=";
 
   meta = {
     description = "PHP static site generator";
