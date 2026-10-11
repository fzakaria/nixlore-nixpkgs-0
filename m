From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kvmtool: 0-unstable-2024-04-09 -> 0-unstable-2026-08-06
Date: Sun, 11 Oct 2026 12:57:37 +0000
Message-ID: <572802.patch.dd4f4e4de381@nixpkgs.nixlore.dev>
In-Reply-To: <572802@nixpkgs.nixlore.dev>
References: <572802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572802/commits/dd4f4e4de3816a32514ab5966bdcad58017b1218
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvmtool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index f89324a5909d..ea22703abe0a 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation {
   pname = "kvmtool";
-  version = "0-unstable-2024-04-09";
+  version = "0-unstable-2026-08-06";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git";
-    rev = "da4cfc3e540341b84c4bbad705b5a15865bc1f80";
-    hash = "sha256-05tNsZauOXe1L1y1YchzvLZm3xOctPJhHCjyAyRnwy4=";
+    rev = "f67bc0bdae9433a9cfd05e65ea2c1bb6102566d9";
+    hash = "sha256-eVE3lM0Xsv11T9IQ694639rLqvjjaee1Ob60vq3Ho3g=";
   };
 
   patches = [ ./strlcpy-glibc-2.38-fix.patch ];
