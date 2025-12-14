From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cache-memoize: 0-unstable-2025-12-05 -> 0-unstable-2025-12-08
Date: Sun, 14 Dec 2025 22:46:22 +0000
Message-ID: <470864.patch.4a803121982a@nixpkgs.nixlore.dev>
In-Reply-To: <470864@nixpkgs.nixlore.dev>
References: <470864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470864/commits/4a803121982a8841046c9273c794d1c077caef93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-cache-memoize/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
index 962900229795..9d22b2423c2f 100644
--- a/pkgs/development/python-modules/django-cache-memoize/default.nix
+++ b/pkgs/development/python-modules/django-cache-memoize/default.nix
@@ -12,15 +12,15 @@
 
 buildPythonPackage rec {
   pname = "django-cache-memoize";
-  version = "0-unstable-2025-12-05";
+  version = "0-unstable-2025-12-08";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peterbe";
     repo = "django-cache-memoize";
     # No tags. See <https://github.com/peterbe/django-cache-memoize/issues/60>.
-    rev = "603602f633b4137af2cb4ff8373831cbef8f27b1";
-    hash = "sha256-PGPnNOjxkyhj5cxWyh3PA6jmdc2Mz3/1y7KBqE63bwU=";
+    rev = "2112fc0507fd2d4128043d49dcccffd0b01320ca";
+    hash = "sha256-4C84AFSOsO51x424hhYNS2sVg3RmRAUi/0Lqr0WkoLY=";
   };
 
   build-system = [
