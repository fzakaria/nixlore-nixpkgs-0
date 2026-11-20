From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkit: 0.34.2 -> 0.35.1
Date: Fri, 20 Nov 2026 19:48:11 +0000
Message-ID: <590980.patch.9d32513ad699@nixpkgs.nixlore.dev>
In-Reply-To: <590980@nixpkgs.nixlore.dev>
References: <590980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590980/commits/9d32513ad69933d6a7c7f492f4c16d173514a5fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildkit/package.nix b/pkgs/by-name/bu/buildkit/package.nix
index 16d2cf9b8dfb..f471a6746f0f 100644
--- a/pkgs/by-name/bu/buildkit/package.nix
+++ b/pkgs/by-name/bu/buildkit/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "buildkit";
-  version = "0.34.2";
+  version = "0.35.1";
 
   src = fetchFromGitHub {
     owner = "moby";
     repo = "buildkit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-T4E8DGcwpu+FvqYXHd2oxUontT/lcKOn/4E0OIrcUpE=";
+    hash = "sha256-OECy7lSY3kMKTIfv1H0eviLr0oJQpPCh1RFk8YEOOIA=";
   };
 
   vendorHash = null;
