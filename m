From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/61] lib.systems.darwinSdkVersion: 11.3 -> 14.4
Date: Tue, 30 Sep 2025 01:44:47 +0000
Message-ID: <447364.patch.cf45eef8ecf8@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/cf45eef8ecf8fe50b44aab0b8b4f651a85de02aa
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 7e78ceb4827a..ee3ad9c0e649 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -360,7 +360,7 @@ let
             null;
         # The canonical name for this attribute is darwinSdkVersion, but some
         # platforms define the old name "sdkVer".
-        darwinSdkVersion = final.sdkVer or "11.3";
+        darwinSdkVersion = final.sdkVer or "14.4";
         darwinMinVersion = final.darwinSdkVersion;
         darwinMinVersionVariable =
           if final.isMacOS then
