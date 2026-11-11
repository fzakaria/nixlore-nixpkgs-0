From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: 2.11.3 -> 2.11.5
Date: Wed, 11 Nov 2026 16:53:09 +0000
Message-ID: <586811.patch.f1833f3fe41c@nixpkgs.nixlore.dev>
In-Reply-To: <586811@nixpkgs.nixlore.dev>
References: <586811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586811/commits/f1833f3fe41ccacee967f1c3ffbae0b34a7a9b95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 237117401bf4..00c9c3f9ff4a 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -19,13 +19,13 @@ flutter347.buildFlutterApplication (
   finalAttrs:
   rec {
     pname = "fluffychat-${targetFlutterPlatform}";
-    version = "2.11.3";
+    version = "2.11.5";
 
     src = fetchFromGitHub {
       owner = "krille-chan";
       repo = "fluffychat";
       tag = "v${version}";
-      hash = "sha256-4kRTrazEVuDatX0doLyojXbi4iHDxL+V5Fc1llKMFyc=";
+      hash = "sha256-hyLBN+qrBuJ/mQ3YeHYML3ZcIV4lYKzo6RlwlcU3+J0=";
     };
 
     inherit pubspecLock;
