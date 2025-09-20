From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmountains: 2.13 -> 2.15
Date: Sat, 20 Sep 2025 13:48:15 +0000
Message-ID: <444639.patch.83e8a0c1c10b@nixpkgs.nixlore.dev>
In-Reply-To: <444639@nixpkgs.nixlore.dev>
References: <444639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444639/commits/83e8a0c1c10b1bd360faa31a4eba9cd7ab8b769e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmountains/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmountains/package.nix b/pkgs/by-name/xm/xmountains/package.nix
index 86b39b9ca976..d005dbbba6dd 100644
--- a/pkgs/by-name/xm/xmountains/package.nix
+++ b/pkgs/by-name/xm/xmountains/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmountains";
-  version = "2.13";
+  version = "2.15";
 
   src = fetchFromGitHub {
     owner = "spbooth";
     repo = "xmountains";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8phhsC2LJc1StnTAFzOBGxbo0kL3G10XJMmOL3jIcS0=";
+    hash = "sha256-xAXEa2QQgWR88o6Zx9ZtXXFYerJByqQ1FojaVkru/O8=";
   };
 
   buildInputs = [
