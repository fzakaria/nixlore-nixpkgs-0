From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wego: 2.3 -> 2.4
Date: Sun, 12 Apr 2026 02:47:12 +0000
Message-ID: <509156.patch.4c498dfcb65f@nixpkgs.nixlore.dev>
In-Reply-To: <509156@nixpkgs.nixlore.dev>
References: <509156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509156/commits/4c498dfcb65fdbc61b4b0db379ae2ce53ce8d073
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wego/package.nix b/pkgs/by-name/we/wego/package.nix
index a47c8d67bac1..934e1ad8a152 100644
--- a/pkgs/by-name/we/wego/package.nix
+++ b/pkgs/by-name/we/wego/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wego";
-  version = "2.3";
+  version = "2.4";
 
   src = fetchFromGitHub {
     owner = "schachmat";
     repo = "wego";
     rev = finalAttrs.version;
-    sha256 = "sha256-YGUll0Wi/oulNMXSrSFeAVe+aGpyFeyXRZTW4ngC3Zk=";
+    sha256 = "sha256-RKVVOgM6eEWTHYb++AVTTjPLm/4R9SHFly4boRw9Ktw=";
   };
 
-  vendorHash = "sha256-aXrXw/7ZtSZXIKDMZuWPV2zAf0e0lU0QCBhua7tHGEY=";
+  vendorHash = "sha256-PSl0bGzyG9XBZPi8+YzLNq3JEm7QtmfX0272xOgtbek=";
 
   meta = {
     homepage = "https://github.com/schachmat/wego";
