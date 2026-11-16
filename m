From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovh-ttyrec: 1.2.0.0 -> 1.2.0.1
Date: Mon, 16 Nov 2026 17:50:59 +0000
Message-ID: <589108.patch.6400b73480bd@nixpkgs.nixlore.dev>
In-Reply-To: <589108@nixpkgs.nixlore.dev>
References: <589108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589108/commits/6400b73480bd0e6c8f8ca67d00f1c3f4bf914fb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovh-ttyrec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/ovh-ttyrec/package.nix b/pkgs/by-name/ov/ovh-ttyrec/package.nix
index 642732283c08..97163d70448d 100644
--- a/pkgs/by-name/ov/ovh-ttyrec/package.nix
+++ b/pkgs/by-name/ov/ovh-ttyrec/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ovh-ttyrec";
-  version = "1.2.0.0";
+  version = "1.2.0.1";
 
   src = fetchFromGitHub {
     owner = "ovh";
     repo = "ovh-ttyrec";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UC0+LW4iheVasCEznXw+OTyxMt3hO59gFhB2YiXCFZI=";
+    hash = "sha256-FBBkUbyHuzvkw0aD/Fy50n/RoIarru7mS3eU8TWk/Q0=";
   };
 
   nativeBuildInputs = [ zstd ];
