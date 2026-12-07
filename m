From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2-agent: 2.16.6 -> 2.16.7
Date: Mon, 07 Dec 2026 10:15:26 +0000
Message-ID: <598692.patch.10a5a3dc5b76@nixpkgs.nixlore.dev>
In-Reply-To: <598692@nixpkgs.nixlore.dev>
References: <598692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598692/commits/10a5a3dc5b7685b3566462de5a525bace042530e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icinga2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index f29fec8cd009..e6c869f4e950 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "icinga2${nameSuffix}";
-  version = "2.16.6";
+  version = "2.16.7";
 
   src = fetchFromGitHub {
     owner = "icinga";
     repo = "icinga2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GwcYYx1EJReySndIGflGaBuF6SWF/41jIOyv+Fyxgck=";
+    hash = "sha256-YiOeRARLV8hmhjPgOsG2WshUJ/Snh0A9aygtRNWE6+A=";
   };
 
   patches = [
