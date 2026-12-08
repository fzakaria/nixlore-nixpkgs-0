From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroma: 3.0.0 -> 3.1.0
Date: Tue, 08 Dec 2026 05:44:12 +0000
Message-ID: <599073.patch.2d438006aa4a@nixpkgs.nixlore.dev>
In-Reply-To: <599073@nixpkgs.nixlore.dev>
References: <599073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599073/commits/2d438006aa4acb54194bbd5c30178e021b8e9eed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroma/package.nix b/pkgs/by-name/ch/chroma/package.nix
index 2328b3ca21fd..3b3928413dfc 100644
--- a/pkgs/by-name/ch/chroma/package.nix
+++ b/pkgs/by-name/ch/chroma/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "chroma";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "alecthomas";
     repo = "chroma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r7K0bjr7g4ljATKioj1QApPyoUS+L2w5pWNu25pyDos=";
+    hash = "sha256-e3+5lxxmD5iHLcSNVkO4pq1/ow7fFMZh8TDepl4s6Vs=";
   };
 
-  vendorHash = "sha256-diejMB2Li7R/Uuhm/kd8+OcQHHqdAOdZe3FPVbjWl3U=";
+  vendorHash = "sha256-lFzorgwcOLi8HU4ZQ9s4fjEWRn/q5pc+Ai7apAIdOIY=";
 
   modRoot = "./cmd/chroma";
 
