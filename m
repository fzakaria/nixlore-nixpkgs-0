From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.24.2949 -> 0.24.3036
Date: Mon, 09 Nov 2026 16:39:51 +0000
Message-ID: <585561.patch.75d590ac9c05@nixpkgs.nixlore.dev>
In-Reply-To: <585561@nixpkgs.nixlore.dev>
References: <585561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585561/commits/75d590ac9c0595557d42a72c9c90db55dfe44f57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jackett/deps.json   | 12 ++++++------
 pkgs/by-name/ja/jackett/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/deps.json b/pkgs/by-name/ja/jackett/deps.json
index 575ead1a8e19..c48ae695a649 100644
--- a/pkgs/by-name/ja/jackett/deps.json
+++ b/pkgs/by-name/ja/jackett/deps.json
@@ -6,8 +6,8 @@
   },
   {
     "pname": "AngleSharp",
-    "version": "1.8.6",
-    "hash": "sha256-mwlYgLKSPFllosNSqik8+Yhr7ezZL6NI0wfUK6obsI0="
+    "version": "1.9.0",
+    "hash": "sha256-bDr9bJ692FpP3oEbqPgc2whl6KqjT0l/GMwyCOUTyvg="
   },
   {
     "pname": "AngleSharp.Xml",
@@ -401,13 +401,13 @@
   },
   {
     "pname": "Polly",
-    "version": "8.8.0",
-    "hash": "sha256-ZV7xox4nUTjMLoHDWFJQuGs6pffDhsefkwHkmGSZwr4="
+    "version": "8.9.0",
+    "hash": "sha256-NRcG/Wt9N9utwENjkIsKDuY0z+kQM0nn1s+ZELDzwVM="
   },
   {
     "pname": "Polly.Core",
-    "version": "8.8.0",
-    "hash": "sha256-Qz675JdkvZJkcYFWRuwIzXGiiOUYUcXnDHvd3UmnlDg="
+    "version": "8.9.0",
+    "hash": "sha256-58jnPAOAYzTyv0MRNtUcAbz+oBUyNzA52uhdhCOgSOU="
   },
   {
     "pname": "SharpZipLib",
diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index 0fbf536425c0..9374e2df859b 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.24.2949";
+  version = "0.24.3036";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TUQ0T8q7KbHvV1EuIH4HKVl3qDlqXd7oXgptAikGl98=";
+    hash = "sha256-D7OAVLifzDDZxdU+CnHAvAAW+esPw8zOJpJZmSl3cYg=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
