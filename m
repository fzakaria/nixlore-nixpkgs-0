From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livekit-protocol: 1.0.12 -> 1.0.6
Date: Tue, 26 Aug 2025 20:06:52 +0000
Message-ID: <437250.patch.9f7a5070acaa@nixpkgs.nixlore.dev>
In-Reply-To: <437250@nixpkgs.nixlore.dev>
References: <437250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437250/commits/9f7a5070acaa0fe3851233472d9a79f6b09117a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
index c2dfe95f1243..3146f6c9c2cf 100644
--- a/pkgs/development/python-modules/livekit-protocol/default.nix
+++ b/pkgs/development/python-modules/livekit-protocol/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "livekit-protocol";
-  version = "1.0.12";
+  version = "1.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "python-sdks";
     tag = "rtc-v${version}";
-    hash = "sha256-NfFlj44aRMA7oUXyIKljNdtb/2MLvjIJGcAvIGNbNxM=";
+    hash = "sha256-iIqyfiWV6lH7t5n4Jk8faOn/HIg3/iWF8D7f9sAjhhg=";
   };
 
   pypaBuildFlags = [ "livekit-protocol" ];
