From: "Philip Hofstetter" <phofstetter@sensational.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] phpExtensions.blackfire: add darwin support for PHP 8.4
Date: Tue, 22 Jul 2025 08:12:41 +0000
Message-ID: <427382.patch.0fcd014ed320@nixpkgs.nixlore.dev>
In-Reply-To: <427382@nixpkgs.nixlore.dev>
References: <427382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427382/commits/0fcd014ed3203e549616586c82ed3389cbb02d92
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blackfire has released PHP 8.4 support on darwin. This commit adds the
required hashes in order to allow blackfire-php usage with PHP 8.4

(cherry picked from commit 8c737c337a8e2150c165316683135cc73b935c19)
---
 pkgs/by-name/bl/blackfire/php-probe.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/blackfire/php-probe.nix b/pkgs/by-name/bl/blackfire/php-probe.nix
index 917f4733c8da..7bd6d1b56b02 100644
--- a/pkgs/by-name/bl/blackfire/php-probe.nix
+++ b/pkgs/by-name/bl/blackfire/php-probe.nix
@@ -52,6 +52,7 @@ let
         "8.1" = "sha256-5EW9BkG154HQ6TrMyan5EhXiGlSRFPXMMTUasIwuC/U=";
         "8.2" = "sha256-hRjh9Bf04LVBtS08fWMxrE1iyn6SGBQfNNLuSyQPjes=";
         "8.3" = "sha256-WWsDPQhu1GXMDe6NhlMuVcwi7wGzRLJcJwxItxFCOiI=";
+        "8.4" = "sha256-tRxQfrFJmyaGRTa5ZWXhSHLx3V6QcBGe0EzKYbOjmG8=";
       };
     };
     "x86_64-darwin" = {
@@ -60,6 +61,7 @@ let
         "8.1" = "sha256-w56HItrNtHA8jj9K5LhGTKFRX5i9UYJpxVwR0eFQe4E=";
         "8.2" = "sha256-vkEAVyZ6Vs3VjWb3oNrlRz5zAzPbgIngeoDAHZLme3Q=";
         "8.3" = "sha256-uzobd13RzYGFrXHyFH0Ud9Qg7AWMPAA5dvHCp7R3HrU=";
+        "8.4" = "sha256-PtMXo/NTV8E32b9aWuuxBoHeeFN3vP2ufEo1Ed0w2iI=";
       };
     };
   };
