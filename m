From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvproxy: 0.9.0 -> 0.9.1
Date: Fri, 27 Nov 2026 18:32:02 +0000
Message-ID: <594300.patch.88edbd200634@nixpkgs.nixlore.dev>
In-Reply-To: <594300@nixpkgs.nixlore.dev>
References: <594300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594300/commits/88edbd200634254b304fe79bd5d3d0ed329791b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gv/gvproxy/package.nix b/pkgs/by-name/gv/gvproxy/package.nix
index 27db7f6adac5..cddbcbc72fa8 100644
--- a/pkgs/by-name/gv/gvproxy/package.nix
+++ b/pkgs/by-name/gv/gvproxy/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gvproxy";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "gvisor-tap-vsock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3vOREfNONdfpu/7QEOfBP/2jsjV4Fi+yesD1UD9I3ZU=";
+    hash = "sha256-yc8kGAN0NWIY1xE4eWihJ0coPsXaNI7cswYYTGmJ5Hk=";
   };
 
   vendorHash = null;
