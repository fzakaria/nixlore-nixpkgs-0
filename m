From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/61] lib.systems.darwinMinVersion: 11.3 -> 14.0
Date: Tue, 30 Sep 2025 01:44:48 +0000
Message-ID: <447364.patch.2ab175889abb@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/2ab175889abbb1a8cff9f5ff4a23f33e8eefdf19
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ee3ad9c0e649..513f9250a1ac 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -361,7 +361,7 @@ let
         # The canonical name for this attribute is darwinSdkVersion, but some
         # platforms define the old name "sdkVer".
         darwinSdkVersion = final.sdkVer or "14.4";
-        darwinMinVersion = final.darwinSdkVersion;
+        darwinMinVersion = "14.0";
         darwinMinVersionVariable =
           if final.isMacOS then
             "MACOSX_DEPLOYMENT_TARGET"
