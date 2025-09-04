From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] php8*Extensions.msgpack: 2.2.0 -> 3.0.0
Date: Thu, 04 Sep 2025 07:52:53 +0000
Message-ID: <440080.patch.2a7dd2ac5020@nixpkgs.nixlore.dev>
In-Reply-To: <440080@nixpkgs.nixlore.dev>
References: <440080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440080/commits/2a7dd2ac5020c76ad07a529320a9a0b50fdd38ca
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://pecl.php.net/package-changelog.php?package=msgpack&release=3.0.0
---
 pkgs/development/php-packages/msgpack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/msgpack/default.nix b/pkgs/development/php-packages/msgpack/default.nix
index b4d8e1bdea79..df746a99829b 100644
--- a/pkgs/development/php-packages/msgpack/default.nix
+++ b/pkgs/development/php-packages/msgpack/default.nix
@@ -1,10 +1,10 @@
 { buildPecl, lib }:
 
 buildPecl rec {
-  version = "2.2.0";
+  version = "3.0.0";
   pname = "msgpack";
 
-  sha256 = "sha256-gqoeQExf9U7EHSogEwXNZZTtFKdSnpEZ+nykV+S70So=";
+  sha256 = "sha256-VTBqhHl9OZxrJpGB7EhGNPGL6hMwu9nXQFBDxZfeac0=";
 
   meta = {
     changelog = "https://pecl.php.net/package-info.php?package=msgpack&version=${version}";
