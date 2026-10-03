From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrok: 2.0.4 -> 2.0.12
Date: Sat, 03 Oct 2026 15:02:48 +0000
Message-ID: <569865.patch.d99bada6cf2e@nixpkgs.nixlore.dev>
In-Reply-To: <569865@nixpkgs.nixlore.dev>
References: <569865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569865/commits/d99bada6cf2e5540390c4ef3ed8047778413680c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zrok/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zr/zrok/package.nix b/pkgs/by-name/zr/zrok/package.nix
index 8e961cef7420..1aab3416d9ac 100644
--- a/pkgs/by-name/zr/zrok/package.nix
+++ b/pkgs/by-name/zr/zrok/package.nix
@@ -23,16 +23,16 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-eO+Pg2ndcs56871NrFOPWy9gFoKZ9poDcDX/IKpIDuw=";
-      aarch64-linux = "sha256-wTQVPXIegws7xXiWELbvwawKraQeEwD6g7ZgmaKaouw=";
-      armv7l-linux = "sha256-JJh5GttKnkIbafl0IoiMcQeEbjIBX2IRB9+jq9c+deE=";
-      aarch64-darwin = "sha256-8X1mVkD4stRy9AFHc9h0HUz07WQ48zL+IXk2i9dFjKQ=";
+      x86_64-linux = "sha256-q/3G2V4me5o3HtGX0CfPvAcQpWnjxTRFfYrSTFHP358=";
+      aarch64-linux = "sha256-37cMWIGO6mPdBKizbxRoAdxkYtFQam2zIKKYjXUirSo=";
+      armv7l-linux = "sha256-h424fu+CFEtQAnwLnJbg/CKaJyr+l1gzsFv6ALes9EE=";
+      aarch64-darwin = "sha256-zlSlAnhdBcESJmz7RvzaT+j5b9zz69WKSFXz4Hg/3pU=";
     }
     .${system} or throwSystem;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zrok";
-  version = "2.0.4";
+  version = "2.0.12";
 
   src = fetchzip {
     url = "https://github.com/openziti/zrok/releases/download/v${finalAttrs.version}/zrok_${finalAttrs.version}_${plat}.tar.gz";
