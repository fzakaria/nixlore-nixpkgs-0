From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.datadog_trace: 1.26.0 -> 1.26.2
Date: Mon, 26 Oct 2026 07:35:31 +0000
Message-ID: <579114.patch.2cfdd4877c91@nixpkgs.nixlore.dev>
In-Reply-To: <579114@nixpkgs.nixlore.dev>
References: <579114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579114/commits/2cfdd4877c9117fec12a9ebf0f767a51f58fb1b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/datadog_trace/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index ecc9eee2aed6..be2a685b81f1 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -16,19 +16,19 @@
 
 buildPecl rec {
   pname = "ddtrace";
-  version = "1.26.0";
+  version = "1.26.2";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-ZwBN2lXX640SKrPgVibnAUtrBZbG9uIV9mZSAEDcHwA=";
+    hash = "sha256-35Pb68wFg/HwuN3qrxRFo/rN9rOdnx30vUScWPQGQ5s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-T5MHDc5aOK4l3HfhGqK7JW69IiPVIe86LYBC1Gu35OA=";
+    hash = "sha256-IcyygiMLiaKkb+4W+YtTQuRrunego6KtbISw5u1egoI=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-O2";
