From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinyproxy: 1.11.2 -> 1.11.3
Date: Sun, 19 Apr 2026 15:12:46 +0000
Message-ID: <511418.patch.f52db20f3186@nixpkgs.nixlore.dev>
In-Reply-To: <511418@nixpkgs.nixlore.dev>
References: <511418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511418/commits/f52db20f318698f150c3f635ce2c5f32289e2fad
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tinyproxy/tinyproxy/compare/1.11.2...1.11.3
(cherry picked from commit a71c54dc3547cbdac3b78caf17860de65946d4c8)
---
 pkgs/by-name/ti/tinyproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyproxy/package.nix b/pkgs/by-name/ti/tinyproxy/package.nix
index 5e7f29489d81..b06a961c36c1 100644
--- a/pkgs/by-name/ti/tinyproxy/package.nix
+++ b/pkgs/by-name/ti/tinyproxy/package.nix
@@ -10,10 +10,10 @@
 
 stdenv.mkDerivation rec {
   pname = "tinyproxy";
-  version = "1.11.2";
+  version = "1.11.3";
 
   src = fetchFromGitHub {
-    hash = "sha256-bpr/O723FmW2gb+85aJrwW5/U7R2HwbePTx15i3rpsE=";
+    hash = "sha256-In/ZG50i2jKl0x7yfSs3KHlBdm8NdXtspMJPiv4BW6g=";
     rev = version;
     repo = "tinyproxy";
     owner = "tinyproxy";
