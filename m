From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certstream-server-go: 1.9.0 -> 1.10.1
Date: Sat, 19 Sep 2026 15:28:26 +0000
Message-ID: <564962.patch.314854012b2d@nixpkgs.nixlore.dev>
In-Reply-To: <564962@nixpkgs.nixlore.dev>
References: <564962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564962/commits/314854012b2d1784d0b6220311c7165838b01670
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certstream-server-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certstream-server-go/package.nix b/pkgs/by-name/ce/certstream-server-go/package.nix
index 9262402d95b5..7d24b1c71eff 100644
--- a/pkgs/by-name/ce/certstream-server-go/package.nix
+++ b/pkgs/by-name/ce/certstream-server-go/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "certstream-server-go";
-  version = "1.9.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "d-Rickyy-b";
     repo = "certstream-server-go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jA7zIffCSsn045ORS8OZiCnSBD6x/ZCZSoPEu6R0DWM=";
+    hash = "sha256-Mia5z/OwjTLsYbZ+IEV6vX2Q6Zu/vJIwGKpyOxZLmPM=";
   };
 
-  vendorHash = "sha256-fFLbEljOxPzkY6LliRIneIMBsMaG0ks7wWZVs/Z9+Ls=";
+  vendorHash = "sha256-OHy5WRmq+Hv2p6KkgxuRtC1NJvpPgO+gS4ghF4MDEIE=";
 
   ldflags = [
     "-s"
