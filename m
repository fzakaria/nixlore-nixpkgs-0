From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretrack: fix build
Date: Tue, 12 Aug 2025 08:27:24 +0000
Message-ID: <433034.patch.bcb02aee12fb@nixpkgs.nixlore.dev>
In-Reply-To: <433034@nixpkgs.nixlore.dev>
References: <433034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433034/commits/bcb02aee12fb6aa89a0f413c30adc5d5a433853a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretrack/package.nix b/pkgs/by-name/li/libretrack/package.nix
index a2e37af40362..ceda0fb98977 100644
--- a/pkgs/by-name/li/libretrack/package.nix
+++ b/pkgs/by-name/li/libretrack/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   fetchFromGitHub,
-  flutterPackages-source,
+  flutter329,
   libappindicator,
 }:
 
-flutterPackages-source.v3_29.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "libretrack";
   version = "1.7.0";
 
