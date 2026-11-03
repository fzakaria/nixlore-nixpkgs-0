From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atmos: 1.233.0 -> 1.233.2
Date: Tue, 03 Nov 2026 13:50:41 +0000
Message-ID: <582690.patch.8c3c04e9e2ac@nixpkgs.nixlore.dev>
In-Reply-To: <582690@nixpkgs.nixlore.dev>
References: <582690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582690/commits/8c3c04e9e2acaee2fd2e952bb3a133db902a32ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atmos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index 27faf839ac9f..bd4e5f3179b9 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "atmos";
-  version = "1.233.0";
+  version = "1.233.2";
 
   src = fetchFromGitHub {
     owner = "cloudposse";
     repo = "atmos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-73kTW7DrrXHaRto25pG3r4i9jWIyIpHOvoInFKhLifk=";
+    hash = "sha256-cEgSN8ooWelJHAwsXNSqDHoF4n6qDJKEZMZ7L8HPxEo=";
   };
 
   vendorHash = "sha256-MI/Vik+xfTb2lO9mxfw9NOF0u2i/MypBBznRLo1azAs=";
