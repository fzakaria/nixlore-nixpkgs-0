From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] fix: typo modifiying -> modifying in firefox.nix
Date: Sun, 01 Mar 2026 06:02:38 +0000
Message-ID: <495442.patch.e55d8d63bf93@nixpkgs.nixlore.dev>
In-Reply-To: <495442@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442/commits/e55d8d63bf931e093312a1eae8cb6a16c8d35e82
X-GitHub-Login: luojiyin1987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 2012fe157e18..180e61231b07 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -254,7 +254,7 @@ in
       description = ''
         AutoConfig files can be used to set and lock preferences that are not covered
         by the policies.json for Mac and Linux. This method can be used to automatically
-        change user preferences or prevent the end user from modifiying specific
+        change user preferences or prevent the end user from modifying specific
         preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
       '';
     };
@@ -265,10 +265,10 @@ in
       description = ''
         AutoConfig files can be used to set and lock preferences that are not covered
         by the policies.json for Mac and Linux. This method can be used to automatically
-        change user preferences or prevent the end user from modifiying specific
+        change user preferences or prevent the end user from modifying specific
         preferences by locking them. More info can be found in <https://support.mozilla.org/en-US/kb/customizing-firefox-using-autoconfig>.
 
-        Files are concated and autoConfig is appended.
+        Files are concatenated and autoConfig is appended.
       '';
     };
 
