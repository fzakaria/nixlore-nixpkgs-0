From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylogout: 0.3 -> 0.4
Date: Sat, 10 Oct 2026 10:45:20 +0000
Message-ID: <572447.patch.153c92191f11@nixpkgs.nixlore.dev>
In-Reply-To: <572447@nixpkgs.nixlore.dev>
References: <572447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572447/commits/153c92191f11b8c2f943d9d37508bdf0c7791cfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waylogout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waylogout/package.nix b/pkgs/by-name/wa/waylogout/package.nix
index 4be519803143..8254337cde3a 100644
--- a/pkgs/by-name/wa/waylogout/package.nix
+++ b/pkgs/by-name/wa/waylogout/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "waylogout";
-  version = "0.3";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "loserMcloser";
     repo = "waylogout";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dsuuTjmZm3IpqXU68LsAz86HNbMFvKhWPYOMG/5Z4jE=";
+    hash = "sha256-h8Ip0Lxe2IGvuye2EvVyBH0hVoaOYlfDEv5ruSTq2h0=";
   };
 
   nativeBuildInputs = [
