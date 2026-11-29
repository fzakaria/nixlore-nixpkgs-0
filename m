From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone: enable structuredAttrs
Date: Sun, 29 Nov 2026 00:13:33 +0000
Message-ID: <594801.patch.dab99c7e8fd9@nixpkgs.nixlore.dev>
In-Reply-To: <594801@nixpkgs.nixlore.dev>
References: <594801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594801/commits/dab99c7e8fd9d61fb6088b382f427a22e399fa13
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclone/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
index a05db9ea9276..d961d756e190 100644
--- a/pkgs/by-name/rc/rclone/package.nix
+++ b/pkgs/by-name/rc/rclone/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
   pname = "rclone";
   version = "1.76.0";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "man"
