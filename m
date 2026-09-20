From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-reva: 7.3.0 -> 7.3.1
Date: Sun, 20 Sep 2026 20:12:36 +0000
Message-ID: <565329.patch.64741c926e1e@nixpkgs.nixlore.dev>
In-Reply-To: <565329@nixpkgs.nixlore.dev>
References: <565329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565329/commits/64741c926e1ea230622518fa64875655d2dba665
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-reva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-reva/package.nix b/pkgs/by-name/mc/mcp-reva/package.nix
index 4ea64db5a8b7..c4d5d2a3c5e1 100644
--- a/pkgs/by-name/mc/mcp-reva/package.nix
+++ b/pkgs/by-name/mc/mcp-reva/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-reva";
-  version = "7.3.0";
+  version = "7.3.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "cyberkaida";
     repo = "reverse-engineering-assistant";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5DVHEcZHq7Thi4L1OJuaOwK/nAqntolYCBEE2acHNHw=";
+    hash = "sha256-eYZeyhXlGwLVa/k77Y5x2OeGo/m9fh3VauzAqB+obxw=";
   };
 
   # setuptools_scm derives the version from git tags, which the tarball lacks.
