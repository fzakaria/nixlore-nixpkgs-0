From: "Jacob Birkett" <spikespaz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: set pname and version
Date: Thu, 02 Oct 2025 18:32:08 +0000
Message-ID: <448051.patch.02dbb29ad960@nixpkgs.nixlore.dev>
In-Reply-To: <448051@nixpkgs.nixlore.dev>
References: <448051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448051/commits/02dbb29ad960d92e4a7891527113fc734314959e
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 03c1f0421530..d729fe92b450 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -55,7 +55,8 @@ let
 in
 
 symlinkJoin {
-  name = "prismlauncher-${prismlauncher'.version}";
+  pname = "prismlauncher";
+  inherit (prismlauncher') version;
 
   paths = [ prismlauncher' ];
 
