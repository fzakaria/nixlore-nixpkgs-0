From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresidfp: 1.2.2 -> 1.2.3
Date: Fri, 09 Oct 2026 06:37:43 +0000
Message-ID: <572025.patch.ecb9e46fb30d@nixpkgs.nixlore.dev>
In-Reply-To: <572025@nixpkgs.nixlore.dev>
References: <572025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572025/commits/ecb9e46fb30df06c355e9427634aaddf62085e79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresidfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libresidfp/package.nix b/pkgs/by-name/li/libresidfp/package.nix
index b507d0acc427..5ec3c05445a3 100644
--- a/pkgs/by-name/li/libresidfp/package.nix
+++ b/pkgs/by-name/li/libresidfp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresidfp";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libresidfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X0T2XlhVge1iM5vic4de7QtEJnCiqGQfFrL8YexDj0M=";
+    hash = "sha256-F3EjOqEcv1JfoEPyA72NRK4FoAbb5Zbhg2FVZ3VRbkM=";
   };
 
   strictDeps = true;
