From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.es-client: use elasticsearch9
Date: Sat, 02 May 2026 16:41:51 +0000
Message-ID: <515908.patch.4f5b5591c8ee@nixpkgs.nixlore.dev>
In-Reply-To: <515908@nixpkgs.nixlore.dev>
References: <515908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515908/commits/4f5b5591c8ee2a664a1a5d36d8ceea61d494bb1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/untergeek/es_client/releases/tag/v9.0.2
---
 pkgs/development/python-modules/es-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/es-client/default.nix b/pkgs/development/python-modules/es-client/default.nix
index bdc4958d1ec0..5f624423b41c 100644
--- a/pkgs/development/python-modules/es-client/default.nix
+++ b/pkgs/development/python-modules/es-client/default.nix
@@ -7,7 +7,7 @@
   dotmap,
   ecs-logging,
   elastic-transport,
-  elasticsearch8,
+  elasticsearch9,
   fetchFromGitHub,
   hatchling,
   mock,
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     dotmap
     ecs-logging
     elastic-transport
-    elasticsearch8
+    elasticsearch9
     pyyaml
     tiered-debug
     voluptuous
