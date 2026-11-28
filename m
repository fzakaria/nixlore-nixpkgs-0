From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearboy: 3.8.21 -> 3.8.22
Date: Sat, 28 Nov 2026 19:57:19 +0000
Message-ID: <594692.patch.79ad2c3ba142@nixpkgs.nixlore.dev>
In-Reply-To: <594692@nixpkgs.nixlore.dev>
References: <594692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594692/commits/79ad2c3ba14285a121733d78c62509793f37cf43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearboy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
index b3503b4fb442..361440938cb9 100644
--- a/pkgs/by-name/ge/gearboy/package.nix
+++ b/pkgs/by-name/ge/gearboy/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gearboy";
-  version = "3.8.21";
+  version = "3.8.22";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearboy";
     tag = finalAttrs.version;
-    hash = "sha256-bjWSVimeRWaP9wN3L3JMDaQuMIB5QcFO7ZxO1Hi4wKk=";
+    hash = "sha256-fBmTQTkfzgCSR+I6aFCdGivQeZeXPsp+Ev1kJK+GyAU=";
   };
 
   __structuredAttrs = true;
