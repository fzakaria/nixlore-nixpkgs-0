From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: 2.338.0 -> 2.338.1
Date: Mon, 26 Oct 2026 12:03:12 +0000
Message-ID: <579194.patch.90338b7343e0@nixpkgs.nixlore.dev>
In-Reply-To: <579194@nixpkgs.nixlore.dev>
References: <579194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579194/commits/90338b7343e0e48c0712dd541cd6c03c8162daf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-runner/deps.json   | 16 ++++++++--------
 pkgs/by-name/gi/github-runner/package.nix |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gi/github-runner/deps.json b/pkgs/by-name/gi/github-runner/deps.json
index 1768142a4ce7..7cfb33672a95 100644
--- a/pkgs/by-name/gi/github-runner/deps.json
+++ b/pkgs/by-name/gi/github-runner/deps.json
@@ -41,8 +41,8 @@
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
-    "version": "10.0.12",
-    "hash": "sha256-DGpOj14Tsf8ZH1kPjSg/zV74tApYX8T39gpAtb/IL+Y="
+    "version": "10.0.13",
+    "hash": "sha256-Xi7LTJkyH1dABR1VbFjfMYlSmBPJ6tda2kltGsrl+cM="
   },
   {
     "pname": "Microsoft.CodeCoverage",
@@ -626,8 +626,8 @@
   },
   {
     "pname": "System.Formats.Asn1",
-    "version": "10.0.12",
-    "hash": "sha256-d4veARxgGKXvZXjLgIhAnRa9hrzjLT7dj/HEh1g5dWE="
+    "version": "10.0.13",
+    "hash": "sha256-eDxUpu+dJZtWZcZJpsw017y/kwXloz44WZPvXy/1aLo="
   },
   {
     "pname": "System.Globalization",
@@ -926,8 +926,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.12",
-    "hash": "sha256-p8X7daytFESON+fislwXbz7Z/A4SPwMIt4N1TlbxNfs="
+    "version": "10.0.13",
+    "hash": "sha256-VO0kV46tNLW1DSWQhCQ0MvEXM+J1S4sZbnmdNBjTBKc="
   },
   {
     "pname": "System.Security.Cryptography.Primitives",
@@ -936,8 +936,8 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.11",
-    "hash": "sha256-YZi5wcj1Rfnt4SygMIWtdPNitbMwJeNEbtfpa0gPTtE="
+    "version": "10.0.13",
+    "hash": "sha256-sLRKzotd7MEpuW3MYoHH6iOJdd0YST9SXw3SoE2pjW0="
   },
   {
     "pname": "System.Security.Cryptography.X509Certificates",
diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index ac61119269a8..2514ac93bd67 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -33,13 +33,13 @@ assert builtins.all (
 
 buildDotnetModule (finalAttrs: {
   pname = "github-runner";
-  version = "2.338.0";
+  version = "2.338.1";
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AUbJ/nB6vuaY5/KMIv09cfLVvPqSF4ca168r2M7UJ8Q=";
+    hash = "sha256-5DwwYacwYLyVkkMuLg/lzS5p5DaPHmJSyjpDeZ5EtJc=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse HEAD > $out/.git-revision
