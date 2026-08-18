From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unconvert: 0-unstable-2025-02-16 -> 0-unstable-2026-08-16
Date: Tue, 18 Aug 2026 23:49:41 +0000
Message-ID: <554116.patch.7900b83cea2c@nixpkgs.nixlore.dev>
In-Reply-To: <554116@nixpkgs.nixlore.dev>
References: <554116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554116/commits/7900b83cea2c06e6fdc72bdface716609022b52c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unconvert/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unconvert/package.nix b/pkgs/by-name/un/unconvert/package.nix
index 5b9069265250..4baef62f1d91 100644
--- a/pkgs/by-name/un/unconvert/package.nix
+++ b/pkgs/by-name/un/unconvert/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "unconvert";
-  version = "0-unstable-2025-02-16";
+  version = "0-unstable-2026-08-16";
 
   src = fetchFromGitHub {
     owner = "mdempsky";
     repo = "unconvert";
-    rev = "4a038b3d31f56ff5ba511953b745c80a2317e4ae";
-    hash = "sha256-97H5rlb4buRT6I3OUID8/UARFtCTDhIxnPCkpFF9RDs=";
+    rev = "33842c47157aa10fcb7bf53e7f67e1bad15b0ecc";
+    hash = "sha256-cxjMdxB1W5HlTZ5MDithCpg5kS0N32uIvm0/Eik6l6k=";
   };
 
-  vendorHash = "sha256-Yh33ZvQoMG9YM8bdxlMYEIwH2QMTwv2HSYSmA4C9EpA=";
+  vendorHash = "sha256-l4DAb6TziWjGbQ6AS6l2wH6VLTuOS5MJiXx+pp1JKk4=";
 
   ldflags = [
     "-s"
