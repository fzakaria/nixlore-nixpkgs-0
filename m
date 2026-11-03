From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.81.1 -> 2.83.0
Date: Tue, 03 Nov 2026 20:34:44 +0000
Message-ID: <582818.patch.63dcb0bde6c7@nixpkgs.nixlore.dev>
In-Reply-To: <582818@nixpkgs.nixlore.dev>
References: <582818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582818/commits/63dcb0bde6c743db7cd2e3d67c5a6da900b99081
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 2cdd933df633..47ac5e7d4ee7 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.81.1";
-  npmDepsHash = "sha256-MQ3Ahnm6pnbzMI1B3oH94Xth0ExUkXrHOuooVqD7A60=";
+  version = "2.83.0";
+  npmDepsHash = "sha256-G6VOXmAKx2NzNQk0kX+EyTU7eUzC6i2inCc/HkX6Nis=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ENqJbMGnfAUzWpxBOM3YL47diKnu+J03sIpWhObXMrA=";
+    hash = "sha256-e0gL35KZFEtd+EcJpaOnnplY6RyOH0SA9a7CHhG5Wvw=";
   };
 
   npmWorkspace = "apps/desktop";
