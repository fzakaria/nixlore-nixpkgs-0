From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shfmt: 3.14.1 -> 3.15.0
Date: Tue, 01 Dec 2026 19:28:31 +0000
Message-ID: <596228.patch.95ccda378b24@nixpkgs.nixlore.dev>
In-Reply-To: <596228@nixpkgs.nixlore.dev>
References: <596228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596228/commits/95ccda378b24586a75c9c157342dfc7310e4fe74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shfmt/package.nix b/pkgs/by-name/sh/shfmt/package.nix
index 9c7ad435859c..156d4c0a8735 100644
--- a/pkgs/by-name/sh/shfmt/package.nix
+++ b/pkgs/by-name/sh/shfmt/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "shfmt";
-  version = "3.14.1";
+  version = "3.15.0";
 
   src = fetchFromGitHub {
     owner = "mvdan";
     repo = "sh";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-taZfXF8i8Kb6RjW7tWMFfaHH8K4OE4FT+U+X0IBaj08=";
+    hash = "sha256-MQthzEJmsdzv3zfUR5CqG800uwvw0Ihvpnoeoq1eJw4=";
   };
 
-  vendorHash = "sha256-OfdXhgPyRRifRK4CylmOqWh0qmZ80mNAhBZtqJlwPPY=";
+  vendorHash = "sha256-ST6qziylJMlZml+Hv6sJSOZIqtYXEHKJcKih/SDJvB4=";
 
   patches = [
     (replaceVars ./version.patch {
