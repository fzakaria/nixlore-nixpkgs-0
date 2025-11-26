From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cache-memoize: 0.2.1 -> 0-unstable-2025-05-05
Date: Wed, 26 Nov 2025 00:43:20 +0000
Message-ID: <465112.patch.1de691fc83b2@nixpkgs.nixlore.dev>
In-Reply-To: <465112@nixpkgs.nixlore.dev>
References: <465112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465112/commits/1de691fc83b26bbc2caceeefc28c81ef7d53058e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-cache-memoize/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
index 440bad6c27da..67928827aec5 100644
--- a/pkgs/development/python-modules/django-cache-memoize/default.nix
+++ b/pkgs/development/python-modules/django-cache-memoize/default.nix
@@ -12,15 +12,15 @@
 
 buildPythonPackage rec {
   pname = "django-cache-memoize";
-  version = "0.2.1";
+  version = "0-unstable-2025-05-05";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peterbe";
     repo = "django-cache-memoize";
     # No tags. See <https://github.com/peterbe/django-cache-memoize/issues/60>.
-    rev = "9a0dc28315b9bd2848973d38b6f63a400a0e0526";
-    hash = "sha256-oORTN53s9GVHiY9tbx5FKb7ygkYUKWgPRJusdB0RfcA=";
+    rev = "e35862db483318ed751467eb576c0022015caa88";
+    hash = "sha256-bXGlbU6doU28dztP4GBPFLm3frRY8FIAvguD0dyfdnU=";
   };
 
   build-system = [
