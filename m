From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tmp
Date: Sun, 09 Nov 2025 08:53:37 +0000
Message-ID: <460003.patch.2dbefa38a61c@nixpkgs.nixlore.dev>
In-Reply-To: <460003@nixpkgs.nixlore.dev>
References: <460003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460003/commits/2dbefa38a61ca531d83815911bd2c528cb23da31
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/froide-food.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/froide-food.nix b/nixos/modules/services/web-apps/froide-food.nix
index cc5c47b70f7b..c5540be3e254 100644
--- a/nixos/modules/services/web-apps/froide-food.nix
+++ b/nixos/modules/services/web-apps/froide-food.nix
@@ -8,11 +8,11 @@ let
 
   cfg = config.services.froide-food;
   pythonFmt = pkgs.formats.pythonVars { };
-  settingsFile = pythonFmt.generate "extra_settings.py" cfg.settings;
+  #settingsFile = pythonFmt.generate "extra_settings.py" cfg.settings;
 
   pkg = cfg.package.overridePythonAttrs (old: {
     postInstall = old.postInstall + ''
-      ln -s ${settingsFile} $out/${pkg.python.sitePackages}/froide_food/project/extra_settings.py
+      #ln -s #$#{settingsFile} $out/#$#{pkg.python.sitePackages}/froide_food/project/extra_settings.py
     '';
   });
 
