From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-web-client: 0.9.0 -> 0.9.1
Date: Sun, 24 Aug 2025 17:28:51 +0000
Message-ID: <436524.patch.7d8b7ce6d12c@nixpkgs.nixlore.dev>
In-Reply-To: <436524@nixpkgs.nixlore.dev>
References: <436524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436524/commits/7d8b7ce6d12cd499785bfd08b7fdaa602604694d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-web-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-web-client/default.nix b/pkgs/development/python-modules/swh-web-client/default.nix
index 4391f8eb8ddf..1a69d6a1f2f4 100644
--- a/pkgs/development/python-modules/swh-web-client/default.nix
+++ b/pkgs/development/python-modules/swh-web-client/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "swh-web-client";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "devel";
     repo = "swh-web-client";
     tag = "v${version}";
-    hash = "sha256-/h3TaEwo2+B89KFpIKi9LH0tlGplsv3y18pC0TKM0jA=";
+    hash = "sha256-JTVu3fCYEDMWAqGwK+0a2AVyJv5DSGfItEss9CbzsRg=";
   };
 
   build-system = [
