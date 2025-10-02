From: "Jacob Birkett" <spikespaz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: inherit pname and version
Date: Thu, 02 Oct 2025 18:30:48 +0000
Message-ID: <448049.patch.163bb071cec7@nixpkgs.nixlore.dev>
In-Reply-To: <448049@nixpkgs.nixlore.dev>
References: <448049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448049/commits/163bb071cec7c3af112ab641af7698fcab04d1c0
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 03c1f0421530..e4b822c82dcc 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -55,7 +55,7 @@ let
 in
 
 symlinkJoin {
-  name = "prismlauncher-${prismlauncher'.version}";
+  inherit (prismlauncher') pname version;
 
   paths = [ prismlauncher' ];
 
