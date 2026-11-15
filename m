From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-fsm-2: 4.2.4 -> 4.3.0
Date: Sun, 15 Nov 2026 01:09:34 +0000
Message-ID: <588416.patch.a37d78e271c7@nixpkgs.nixlore.dev>
In-Reply-To: <588416@nixpkgs.nixlore.dev>
References: <588416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588416/commits/a37d78e271c7a00421eb7dcd52a75d415eece181
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115010934.04eZDO2rt0_CZZgPIepDWB7U238BbjkeSgmUxWLIlqk@z>

---
 pkgs/development/python-modules/django-fsm-2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-fsm-2/default.nix b/pkgs/development/python-modules/django-fsm-2/default.nix
index ff67442caffc..767b6f0b9cbd 100644
--- a/pkgs/development/python-modules/django-fsm-2/default.nix
+++ b/pkgs/development/python-modules/django-fsm-2/default.nix
@@ -17,14 +17,14 @@
 buildPythonPackage (finalAttrs: {
   pname = "django-fsm-2";
   # 4.3.0 changed the `State.get_state` signature, breaking inventree
-  version = "4.2.4";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-commons";
     repo = "django-fsm-2";
     tag = finalAttrs.version;
-    hash = "sha256-iSFNhAJNrag7EeLO55TFonGU9E0P1mqJtR8PGwK1QCk=";
+    hash = "sha256-fk8Oto1ccjAzObJknKPmHzs3S5ywcd2zwu8J2mz8UcI=";
   };
 
   build-system = [
