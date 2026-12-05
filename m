From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librclone: enable structuredAttrs
Date: Sat, 05 Dec 2026 22:27:57 +0000
Message-ID: <598123.patch.4e1acac0c7ca@nixpkgs.nixlore.dev>
In-Reply-To: <598123@nixpkgs.nixlore.dev>
References: <598123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598123/commits/4e1acac0c7ca0684908930acd59be4a0bc96122d
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librclone/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/librclone/package.nix b/pkgs/by-name/li/librclone/package.nix
index 9bec78f80a8b..6197ee652877 100644
--- a/pkgs/by-name/li/librclone/package.nix
+++ b/pkgs/by-name/li/librclone/package.nix
@@ -28,6 +28,8 @@ buildGoModule {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Rclone as a C library";
     homepage = "https://github.com/rclone/rclone/tree/master/librclone";
