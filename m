From: "Stephen Judkins" <stephen@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Upgrade NodeJS 24 to 24.14.1
Date: Thu, 02 Apr 2026 19:34:15 +0000
Message-ID: <506101.patch.b5d77c56e820@nixpkgs.nixlore.dev>
In-Reply-To: <506101@nixpkgs.nixlore.dev>
References: <506101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506101/commits/b5d77c56e8201e50ce04c75734e1cde06de13b71
X-GitHub-Login: stephenjudkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 872cbd4bf222..5684da7be2ec 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "24.14.0";
-  sha256 = "9fe025ef4028aba95d16e7810518bf4a5e8abfb0bdc07d8a3fdbb0afd538d77f";
+  version = "24.14.1";
+  sha256 = "7822507713f202cf2a551899d250259643f477b671706db421a6fb55c4aa0991";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
