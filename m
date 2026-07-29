From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeefPlugins.musical-spectrum: fix verison
Date: Wed, 29 Jul 2026 01:52:55 +0000
Message-ID: <546914.patch.d0d5c5a56230@nixpkgs.nixlore.dev>
In-Reply-To: <546914@nixpkgs.nixlore.dev>
References: <546914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546914/commits/d0d5c5a562305291e0d228cb096cec5e2d03ddc8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
index 4a25d26d7068..eac2c211ad69 100644
--- a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "deadbeef-musical-spectrum-plugin";
-  version = "unstable-2020-07-01";
+  version = "0-unstable-2020-07-01";
 
   src = fetchFromGitHub {
     owner = "cboxdoerfer";
