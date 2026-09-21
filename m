From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry: 160.4 -> 160.5
Date: Mon, 21 Sep 2026 12:59:42 +0000
Message-ID: <565542.patch.89470fc0ec5e@nixpkgs.nixlore.dev>
In-Reply-To: <565542@nixpkgs.nixlore.dev>
References: <565542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565542/commits/89470fc0ec5e1e5cd0414e8fd3c7f5b864073b22
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/deps.json   | 21 +++++++++++++--------
 pkgs/by-name/mi/mindustry/package.nix |  6 +++---
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mi/mindustry/deps.json b/pkgs/by-name/mi/mindustry/deps.json
index c6add651a088..365a14742115 100644
--- a/pkgs/by-name/mi/mindustry/deps.json
+++ b/pkgs/by-name/mi/mindustry/deps.json
@@ -7,14 +7,19 @@
    "module": "sha256-4OnGk4UsPE50E7Q9V9suDCsm0RF0SWFNKJoPSPU9r2c=",
    "pom": "sha256-UukU923dR7GWImrL4fdRbVD/rIci4YvxFNTdSZ35NP4="
   },
-  "Anuken#steamworks4j/da41c05b7a2a44c8625ca0ba7d6ca1a2e73f621a": {
-   "jar": "sha256-+8oDVVVbQSpioDAUXKm+vqe3YutsioD4eON7bp9JW0k=",
-   "pom": "sha256-F0jV/Pn+62IzshAyMgSj/kWaAcs98nH+iFEH4m0D8q0="
-  },
-  "Anuken/steamworks4j#build/da41c05b7a2a44c8625ca0ba7d6ca1a2e73f621a": {
-   "jar": "sha256-aUW6wELo6ixScFyjAAACxDsv1pc5Qy22JAxxHfu99ns=",
-   "module": "sha256-G4us5o9uhVf5uovjADWvn4uzac+lqhNaPIlQgLai2eg=",
-   "pom": "sha256-gqPxOnpZeJXAWsPvVZr5ja/aoMgxY/3Fp0zHNBuvh5I="
+  "Anuken#steamworks4j/185e76cfe630a6f0e1dd7b9bf57be41f6064a1f2": {
+   "jar": "sha256-u7DndjefpYoMZHGXyCEQ6SiCJHOxGhNdbbqysEi1G3E=",
+   "pom": "sha256-dAL3zB4KXhq2D0Mzkq7R9Ug9T17niuDIw2Km8ehzD3k="
+  },
+  "Anuken/steamworks4j#build/185e76cfe630a6f0e1dd7b9bf57be41f6064a1f2": {
+   "jar": "sha256-uhqEu6uMWkqluaI0OmqapaHEdUDpNFvrySK220dgIbM=",
+   "module": "sha256-4PJLhuGy9BsqFXngQ3k2GrbRkrfSVRJkOFGptzodumI=",
+   "pom": "sha256-fRij0V1R7rsszmkBsrMUXvRGVBSgCiL5W9waDn5wXq4="
+  },
+  "Anuken/steamworks4j#server/185e76cfe630a6f0e1dd7b9bf57be41f6064a1f2": {
+   "jar": "sha256-el/H21OQGvL+6BIrKLoyUnFs3rL+Le3gf0yBPHYQTCQ=",
+   "module": "sha256-1v/ce/WcEA8YsOsEnianBhrS9wkVyCLYExa4gj8IawY=",
+   "pom": "sha256-mD//pNi+WFVq5CJzcF8MLEzGULfC+3h1XZ0Y3YgMIAU="
   }
  },
  "https://plugins.gradle.org/m2": {
diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 14e781292309..74426ea5cec1 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -38,7 +38,7 @@
 
 let
   pname = "mindustry";
-  version = "160.4";
+  version = "160.5";
   buildVersion = makeBuildVersion version;
 
   jdk = jdk17;
@@ -48,14 +48,14 @@ let
     owner = "Anuken";
     repo = "Mindustry";
     tag = "v${version}";
-    hash = "sha256-gWAsYavRkRfdJ89IHrbK89Jwp/Whvu2FnswlJBb1rfQ=";
+    hash = "sha256-mXcRjGdge3gdAS4+iQRymj7CClcCqcKHCY/LOX6aM90=";
   };
   Arc = fetchFromGitHub {
     name = "Arc-source";
     owner = "Anuken";
     repo = "Arc";
     tag = "v${version}";
-    hash = "sha256-V4j0VNwcc1C5xaWiE1cPEKLah+ba3ahPANPEVi43cCE=";
+    hash = "sha256-eddeIEpI8EEKeZgUq/vzsFN6hMgCQZILxL18yNXynoU=";
   };
   soloud = fetchFromGitHub {
     owner = "Anuken";
