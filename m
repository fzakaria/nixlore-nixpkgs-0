From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-plugin-countdown: 2.2.0 -> 2.2.1
Date: Sun, 08 Nov 2026 19:40:20 +0000
Message-ID: <585075.patch.558cb514656d@nixpkgs.nixlore.dev>
In-Reply-To: <585075@nixpkgs.nixlore.dev>
References: <585075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585075/commits/558cb514656d31c07fd84f1e1cdb8ec2ef3a6315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-plugin-countdown.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
index aa09869198a9..aed0df4a42d3 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
@@ -9,13 +9,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-plugin-countdown";
-  version = "2.2.0";
+  version = "2.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "ashmanix";
     repo = "obs-plugin-countdown";
     tag = finalAttrs.version;
-    hash = "sha256-0E2pNRg4vwXK54aYuWYZyuRJaNrpwX7X0Dq6V8B/SgA=";
+    hash = "sha256-nWHOraPfFXDJ13uLa5vvKfqXumTa7atUV6qqFHelClQ=";
   };
 
   buildInputs = [
