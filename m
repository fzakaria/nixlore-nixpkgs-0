From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapids-logger: 0.2.3 -> 0.3.0
Date: Thu, 15 Oct 2026 00:46:15 +0000
Message-ID: <574208.patch.535b1815c7ac@nixpkgs.nixlore.dev>
In-Reply-To: <574208@nixpkgs.nixlore.dev>
References: <574208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574208/commits/535b1815c7acb64e1b4f53c5d9b1fc1461812a22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapids-logger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapids-logger/package.nix b/pkgs/by-name/ra/rapids-logger/package.nix
index 32975fcce031..27c59a4bd70f 100644
--- a/pkgs/by-name/ra/rapids-logger/package.nix
+++ b/pkgs/by-name/ra/rapids-logger/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapids-logger";
-  version = "0.2.3";
+  version = "0.3.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rapidsai";
     repo = "rapids-logger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yRvO/+SCJThzYvYrt0ZudJojFUfO21OlEIy5G4HjtJ0=";
+    hash = "sha256-YRGq5KtVvpi8liLMjrYSsG1PvBxUDD394Kz7LTaLWH0=";
   };
 
   nativeBuildInputs = [
