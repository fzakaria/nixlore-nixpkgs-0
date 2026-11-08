From: "Jonas Dedden" <jonas.dedden@blackforestlabs.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] uv: 0.13.0 -> 0.13.1
Date: Sun, 08 Nov 2026 12:37:38 +0000
Message-ID: <584935.patch.e008985465e7@nixpkgs.nixlore.dev>
In-Reply-To: <584935@nixpkgs.nixlore.dev>
References: <584935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584935/commits/e008985465e78566e788233a86bc3e88aaa8d2b1
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 769f826a5247abfb580980cab169cf6778df6b04)
---
 pkgs/by-name/uv/uv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 3922fc20b278..b7ba5a0b055d 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -21,17 +21,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uv";
-  version = "0.13.0";
+  version = "0.13.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     tag = finalAttrs.version;
-    hash = "sha256-xuC7aRvs7Cz5kXBSl65atxoji5zk9ACNHAoHiljj8Oo=";
+    hash = "sha256-+yl2XsAViHL1y91cI2z6VXbwf1Tt0uQ5sE3O2g2f1mw=";
   };
 
-  cargoHash = "sha256-fGSkvK12wafGRSH2vmXrTncENwFNw0jTbKRXTwtnO9s=";
+  cargoHash = "sha256-jbMVOFrG9HDtBXCAFYvI8zXujeM5Z6Cr1/qfKfrRyxU=";
 
   buildInputs = [
     aws-lc
