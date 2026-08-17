From: "kintrix007" <60898798+kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc-bittorrent: 2.16 -> 2.17
Date: Mon, 17 Aug 2026 19:10:51 +0000
Message-ID: <553688.patch.088d62270379@nixpkgs.nixlore.dev>
In-Reply-To: <553688@nixpkgs.nixlore.dev>
References: <553688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553688/commits/088d62270379173b7697335c5a4a675d5958dfec
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc-bittorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
index 134f1314aec4..15fafef463df 100644
--- a/pkgs/by-name/vl/vlc-bittorrent/package.nix
+++ b/pkgs/by-name/vl/vlc-bittorrent/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vlc-bittorrent";
-  version = "2.16";
+  version = "2.17";
 
   src = fetchFromGitHub {
     owner = "johang";
     repo = "vlc-bittorrent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-e2oMZGE7D93SbwYTb1a4BPN+P8P3rJ2iGtKC4vwdfhI=";
+    hash = "sha256-/+U648Dw8CJ76ElvSnMsrXOVx0jGjCIv6bmgwzFFZhk=";
   };
 
   nativeBuildInputs = [
