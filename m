From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shoko: 5.2.4 -> 5.2.5
Date: Fri, 30 Jan 2026 12:57:41 +0000
Message-ID: <485313.patch.db79d1edb008@nixpkgs.nixlore.dev>
In-Reply-To: <485313@nixpkgs.nixlore.dev>
References: <485313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485313/commits/db79d1edb008e58d00fa15593b77d82a24df8d02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shoko/deps.json   | 8 ++++----
 pkgs/by-name/sh/shoko/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shoko/deps.json b/pkgs/by-name/sh/shoko/deps.json
index b6a073b86b27..bf36441b2b94 100644
--- a/pkgs/by-name/sh/shoko/deps.json
+++ b/pkgs/by-name/sh/shoko/deps.json
@@ -46,13 +46,13 @@
   },
   {
     "pname": "Magick.NET-Q8-AnyCPU",
-    "version": "14.9.1",
-    "hash": "sha256-4svX77hA0bfAo9Lbbks6RfAwB4DbUI8mwduMbmyaEfQ="
+    "version": "14.10.2",
+    "hash": "sha256-A59uS2ahwzpbr+MAlUV+dGroLYShs12X7SoRHe8ogxc="
   },
   {
     "pname": "Magick.NET.Core",
-    "version": "14.9.1",
-    "hash": "sha256-FkFcEeK08Jrp9y1znQzy4uyW6sMU1bVi3s5e5em2of4="
+    "version": "14.10.2",
+    "hash": "sha256-Dbx2XVhb0oe0zz1I9XAT+d41fY3hqwQIxt53zKlU+6k="
   },
   {
     "pname": "MessagePack",
diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
index b378d8cf67c0..ee87e1e50a0f 100644
--- a/pkgs/by-name/sh/shoko/package.nix
+++ b/pkgs/by-name/sh/shoko/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "shoko";
-  version = "5.2.4";
+  version = "5.2.5";
 
   src = fetchFromGitHub {
     owner = "ShokoAnime";
     repo = "ShokoServer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dV2q1eCCBsqe/zsmVoCyBpnbUXQ2tPoWWlZTypZLHV8=";
+    hash = "sha256-NH7HCneYR0LP96jihz8aS8ifcxnCm7h5GnIYf1k5274=";
     fetchSubmodules = true;
   };
 
