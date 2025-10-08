From: "David Lynch" <davite3@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: bump clusterctl
Date: Wed, 08 Oct 2025 14:35:18 +0000
Message-ID: <449947.patch.eb9a506a2b3a@nixpkgs.nixlore.dev>
In-Reply-To: <449947@nixpkgs.nixlore.dev>
References: <449947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449947/commits/eb9a506a2b3af90caf407cf4f914abb0911b6a27
X-GitHub-Login: coillteoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clusterctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clusterctl/package.nix b/pkgs/by-name/cl/clusterctl/package.nix
index 76561c3d0818..3835fce15c40 100644
--- a/pkgs/by-name/cl/clusterctl/package.nix
+++ b/pkgs/by-name/cl/clusterctl/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule rec {
   pname = "clusterctl";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
