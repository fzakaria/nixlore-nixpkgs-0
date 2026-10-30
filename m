From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airtame: 4.16.0 -> 4.16.1
Date: Fri, 30 Oct 2026 01:14:21 +0000
Message-ID: <580762.patch.6f42bcdb06bf@nixpkgs.nixlore.dev>
In-Reply-To: <580762@nixpkgs.nixlore.dev>
References: <580762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580762/commits/6f42bcdb06bf64efd49c73a1b3d332e67092a325
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airtame/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
index 20e774b63ceb..687d1dc81f86 100644
--- a/pkgs/by-name/ai/airtame/package.nix
+++ b/pkgs/by-name/ai/airtame/package.nix
@@ -71,11 +71,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "airtame-application";
-  version = "4.16.0";
+  version = "4.16.1";
 
   src = fetchurl {
     url = "https://downloads.airtame.com/app/latest/linux/Airtame-${finalAttrs.version}.deb";
-    hash = "sha256-wjWuPqXXonxbaobwl6dpYmUHA5W3+LXYskFJLUsjDf8=";
+    hash = "sha256-Kp0SUMuz8LX2/e4ZiOdKD6m5/Zk+Q6rziApm16QbG0E=";
   };
 
   nativeBuildInputs = [
