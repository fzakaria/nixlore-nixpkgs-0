From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] andi: 0.14 -> 1.15
Date: Sun, 15 Feb 2026 17:18:09 +0000
Message-ID: <490758.patch.91ebb9828e37@nixpkgs.nixlore.dev>
In-Reply-To: <490758@nixpkgs.nixlore.dev>
References: <490758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490758/commits/91ebb9828e37d342b6af7ce7741ba99dcaeb86de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/andi/package.nix b/pkgs/by-name/an/andi/package.nix
index 17b89a5b4d6f..bd93f7411450 100644
--- a/pkgs/by-name/an/andi/package.nix
+++ b/pkgs/by-name/an/andi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "andi";
-  version = "0.14";
+  version = "1.15";
 
   src = fetchFromGitHub {
     owner = "evolbioinf";
     repo = "andi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tjQ9exFyqu/xnbUGpF6k0kE5C1D93kISjRErwHfjW9E=";
+    hash = "sha256-199CjhOdC0BnNyhhTSn/DWmqn/0vSziV+aW2shE1Vuo=";
   };
 
   nativeBuildInputs = [
