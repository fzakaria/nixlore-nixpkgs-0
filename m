From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cache-memoize: 0-unstable-2025-05-05 -> 0-unstable-2025-12-05
Date: Mon, 08 Dec 2025 14:37:43 +0000
Message-ID: <469006.patch.96878c34e7e2@nixpkgs.nixlore.dev>
In-Reply-To: <469006@nixpkgs.nixlore.dev>
References: <469006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469006/commits/96878c34e7e21fb800ab97089e225cd47d669bbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-cache-memoize/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
index 67928827aec5..962900229795 100644
--- a/pkgs/development/python-modules/django-cache-memoize/default.nix
+++ b/pkgs/development/python-modules/django-cache-memoize/default.nix
@@ -12,15 +12,15 @@
 
 buildPythonPackage rec {
   pname = "django-cache-memoize";
-  version = "0-unstable-2025-05-05";
+  version = "0-unstable-2025-12-05";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peterbe";
     repo = "django-cache-memoize";
     # No tags. See <https://github.com/peterbe/django-cache-memoize/issues/60>.
-    rev = "e35862db483318ed751467eb576c0022015caa88";
-    hash = "sha256-bXGlbU6doU28dztP4GBPFLm3frRY8FIAvguD0dyfdnU=";
+    rev = "603602f633b4137af2cb4ff8373831cbef8f27b1";
+    hash = "sha256-PGPnNOjxkyhj5cxWyh3PA6jmdc2Mz3/1y7KBqE63bwU=";
   };
 
   build-system = [
