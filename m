From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cache-memoize: 0-unstable-2025-12-08 -> 0-unstable-2026-03-01
Date: Sat, 07 Mar 2026 20:52:52 +0000
Message-ID: <497692.patch.ba446ede53de@nixpkgs.nixlore.dev>
In-Reply-To: <497692@nixpkgs.nixlore.dev>
References: <497692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497692/commits/ba446ede53de68ffb9f20f8bfb81c4311893f4ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-cache-memoize/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
index 9d22b2423c2f..e1e279beb57f 100644
--- a/pkgs/development/python-modules/django-cache-memoize/default.nix
+++ b/pkgs/development/python-modules/django-cache-memoize/default.nix
@@ -12,15 +12,15 @@
 
 buildPythonPackage rec {
   pname = "django-cache-memoize";
-  version = "0-unstable-2025-12-08";
+  version = "0-unstable-2026-03-01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peterbe";
     repo = "django-cache-memoize";
     # No tags. See <https://github.com/peterbe/django-cache-memoize/issues/60>.
-    rev = "2112fc0507fd2d4128043d49dcccffd0b01320ca";
-    hash = "sha256-4C84AFSOsO51x424hhYNS2sVg3RmRAUi/0Lqr0WkoLY=";
+    rev = "4f4c5e323abb7975a10b70f38a619db4a74d5823";
+    hash = "sha256-DqW9P1Su/KVrDvEicHpHg7/L6Wqg1ShEVkYSSNm9Kp0=";
   };
 
   build-system = [
