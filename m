From: "Vlad Petrov" <ejiek@tpobeh.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass-secret-service: 0-unstable-2023-12-16 -> 0-unstable-2026-07-15
Date: Sat, 18 Jul 2026 12:21:54 +0000
Message-ID: <543214.patch.ae83ba71d425@nixpkgs.nixlore.dev>
In-Reply-To: <543214@nixpkgs.nixlore.dev>
References: <543214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543214/commits/ae83ba71d42556c38312ebc3382f88f385abfe78
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pass-secret-service/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pass-secret-service/package.nix b/pkgs/by-name/pa/pass-secret-service/package.nix
index 4f9dd3538b6e..3926daa2efa1 100644
--- a/pkgs/by-name/pa/pass-secret-service/package.nix
+++ b/pkgs/by-name/pa/pass-secret-service/package.nix
@@ -14,14 +14,14 @@ python3.pkgs.buildPythonApplication {
   # PyPI has old alpha version. Since then the project has switched from using a
   # seemingly abandoned D-Bus package pydbus and started using maintained
   # dbus-next. So let's use latest from GitHub.
-  version = "0-unstable-2023-12-16";
+  version = "0-unstable-2026-07-15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdellweg";
     repo = "pass_secret_service";
-    rev = "6335c85d9a790a6472e3de6eff87a15208caa5dc";
-    hash = "sha256-SSmI3HJCUWuwFXCu3Zg66X18POlzp3ADRj7HeE8GRio=";
+    rev = "4ba0f4b6c0667192263c385c13b5ec42a87af9ff";
+    hash = "sha256-BaAULmeTxsj6uk3Aqe7ft/uN14M/b1U3ga7S71+lE68=";
   };
 
   # Need to specify session.conf file for tests because it won't be found under
