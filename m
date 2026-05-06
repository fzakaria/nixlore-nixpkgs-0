From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog_trace: 1.16.0 -> 1.19.1
Date: Wed, 06 May 2026 21:43:37 +0000
Message-ID: <517449.patch.6abb3f4acd9c@nixpkgs.nixlore.dev>
In-Reply-To: <517449@nixpkgs.nixlore.dev>
References: <517449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517449/commits/6abb3f4acd9cdf52a8e38aeceb060d28eb70ffb0
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/datadog_trace/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index 72cff19d2bec..ef3f08d604d4 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -13,19 +13,19 @@
 
 buildPecl rec {
   pname = "ddtrace";
-  version = "1.16.0";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-o9g0PT/EbBlB9h2FGyYJsKoNUcJIhGR0hv3owztcvcw=";
+    hash = "sha256-eI7ZKZzCzV+YPIwiQ95QM1VSeIhZwFFqrpcT1FOF/Vk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-vcM+iLpJiIxMqw/Xgq4E3hbY77+H1T1UkdJpUOO6dmo=";
+    hash = "sha256-vnfarWt6xdSPg9T4vHuvk92VX4W45i3vxjko8L2ek7U=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-O2";
