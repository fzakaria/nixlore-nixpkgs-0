From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legit-web: 0.2.4 -> 0.2.5
Date: Fri, 30 Oct 2026 00:57:48 +0000
Message-ID: <580757.patch.6c52e46ad13b@nixpkgs.nixlore.dev>
In-Reply-To: <580757@nixpkgs.nixlore.dev>
References: <580757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580757/commits/6c52e46ad13bca8a3fa7495cb34d385398af9cc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legit-web/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/legit-web/package.nix b/pkgs/by-name/le/legit-web/package.nix
index 03cde8215d28..db087788d2c6 100644
--- a/pkgs/by-name/le/legit-web/package.nix
+++ b/pkgs/by-name/le/legit-web/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "legit";
-  version = "0.2.4";
+  version = "0.2.5";
 
   src = fetchFromGitHub {
     repo = "legit";
     owner = "icyphox";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2XeIAeneSKf8TSWOunvRJ7N+3IrmOUjS79ZubsGne9E=";
+    hash = "sha256-TMwfboBeeyPSzHoI8WHrj9sirO2dc+nCb+YDdFJMKoA=";
   };
 
-  vendorHash = "sha256-4XplNx+Pyv6dn+ophBFxQ3lv3xAf1jP2DpLYX1RenvQ=";
+  vendorHash = "sha256-ynv0pBdVPIhTz7RvCwVWr0vUWwfw+PEjFXs9PdQMqm8=";
 
   postInstall = ''
     mkdir -p $out/lib/legit/templates
