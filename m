From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.velbus-aio: 2025.12.0 -> 2026.1.0
Date: Thu, 01 Jan 2026 12:52:52 +0000
Message-ID: <475889.patch.c1647d3afd28@nixpkgs.nixlore.dev>
In-Reply-To: <475889@nixpkgs.nixlore.dev>
References: <475889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475889/commits/c1647d3afd2884a067323c55446bee046294ecea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Cereal2nd/velbus-aio/compare/2025.12.0...2026.1.0

Changelog: https://github.com/Cereal2nd/velbus-aio/releases/tag/2026.1.0
---
 pkgs/development/python-modules/velbus-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index c269c46175be..1080d2476854 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "velbus-aio";
-  version = "2025.12.0";
+  version = "2026.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = version;
-    hash = "sha256-DmS5XvYUXGYLQWoXNlqsQ4tFsdWMqiJhHYokbuZT67c=";
+    hash = "sha256-muU7wBJteeMAjxTS07tHAEouq6Z3U+VCf9pMcQs0diQ=";
     fetchSubmodules = true;
   };
 
