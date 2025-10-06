From: "albertvala" <hater@hater.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add hater
Date: Mon, 06 Oct 2025 19:33:13 +0000
Message-ID: <449230.patch.69be2cd8d001@nixpkgs.nixlore.dev>
In-Reply-To: <449230@nixpkgs.nixlore.dev>
References: <449230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449230/commits/69be2cd8d001823d1bfe780e4760e5ac92586b94
X-GitHub-Login: haterdotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 7 +++++++
 pkgs/by-name/li/libvdpau-va-gl/package.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abdcc8560077..229836da7232 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10060,6 +10060,13 @@
     githubId = 79340822;
     keys = [ { fingerprint = "3582 5B85 66C8 4F36 45C7  EC42 809F 7938 9CB1 8650"; } ];
   };
+  hater = {
+    name = "hater.dev";
+    github = "haterdotdev";
+    githubId = 101119701;
+    email = "hater@hater.dev";
+    keys = [ { fingerprint = "CC93 78E4 51B6 3490 8101  5260 3FB8 AFB5 95FA E565"; } ];
+  };
   havvy = {
     email = "ryan.havvy@gmail.com";
     github = "Havvy";
diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index 3701ebfe05bd..3d5db2b1a233 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation {
     description = "VDPAU driver with OpenGL/VAAPI backend";
     license = licenses.lgpl3;
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = [ maintainers.hater ];
   };
 }
