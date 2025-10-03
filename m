From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-external-monitor-brightness: 0.0.1-unstable-2025-08-05 -> 0.0.1-unstable-2025-09-17
Date: Fri, 03 Oct 2025 00:57:40 +0000
Message-ID: <448108.patch.cf948068259e@nixpkgs.nixlore.dev>
In-Reply-To: <448108@nixpkgs.nixlore.dev>
References: <448108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448108/commits/cf948068259ec62a06125e2ffc70bd5319773dd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                                             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
index b1d0bcb8a794..0e6d051ed6b2 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
@@ -11,13 +11,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-external-monitor-brightness";
-  version = "0.0.1-unstable-2025-08-05";
+  version = "0.0.1-unstable-2025-09-17";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ext-applet-external-monitor-brightness";
-    rev = "23104965bd9ab1988b040a60f3f1e5d64038e7ce";
-    hash = "sha256-+Hu9bLEbue9bXaGfKa3InhdFI6qsBxccyQY8qzBYFPk=";
+    rev = "1f648171fcc1b187ca6603b78c650ea0f33daa79";
+    hash = "sha256-QXQqHtXYoq2cg2DKL8DHZz2T+MsnCtI5mRJP036UC2U=";
   };
 
   cargoHash = "sha256-ou7iukl1pHMfcJNemwLdZYYxugbJJQ53XpCYowUTj90=";
