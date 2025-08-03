From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] CMakeLists: add find_package YAMLCPP
Date: Sun, 03 Aug 2025 13:21:29 +0000
Message-ID: <430636.patch.527df9800ab0@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/527df9800ab014973db462888d88cac73b89ed6c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Find yamlcpp, even if it is named libyaml-cpp.so (with a dash) as it is
the case in Alpine Linux.
---
 pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
index 5d74c7412793..d928885e86a0 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
@@ -29,6 +29,8 @@ project(calamares-branding LANGUAGES CXX)
 
 find_package(Calamares 3.2.26 REQUIRED)
 
+find_package(YAMLCPP REQUIRED)
+
 ### BRANDING
 #
 # Typically you would use only one branding, since that's
