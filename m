From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.limnoria: 2026.5.8 -> 2026.10.4
Date: Tue, 01 Dec 2026 00:05:10 +0000
Message-ID: <595870.patch.933c8d4f8066@nixpkgs.nixlore.dev>
In-Reply-To: <595870@nixpkgs.nixlore.dev>
References: <595870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595870/commits/933c8d4f8066cd7b0cf7d14e0c77d39f4cb150a8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/limnoria/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 6f476bed7fcd..c769d584ae97 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "limnoria";
-  version = "2026.5.8";
+  version = "2026.10.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-rJzXMC98+SNQlNnkdMK/YL7jln0UYL57rmzHQetUrvk=";
+    hash = "sha256-sh6Yasf5kFqWU9/5GdtG3p4nBo+otouHiyxXbN6rfHw=";
   };
 
   postPatch = ''
