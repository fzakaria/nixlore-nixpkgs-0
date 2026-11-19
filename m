From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eksctl: 0.231.0 -> 0.232.0
Date: Thu, 19 Nov 2026 23:23:44 +0000
Message-ID: <590659.patch.64f125e491e6@nixpkgs.nixlore.dev>
In-Reply-To: <590659@nixpkgs.nixlore.dev>
References: <590659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590659/commits/64f125e491e64dc854d5d203c15bf1de5f4b7759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/eksctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ek/eksctl/package.nix b/pkgs/by-name/ek/eksctl/package.nix
index 90832d6f048d..3eacc106e0ad 100644
--- a/pkgs/by-name/ek/eksctl/package.nix
+++ b/pkgs/by-name/ek/eksctl/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "eksctl";
-  version = "0.231.0";
+  version = "0.232.0";
 
   src = fetchFromGitHub {
     owner = "eksctl-io";
     repo = "eksctl";
     rev = finalAttrs.version;
-    hash = "sha256-+YVLF4ORRzKK5c0kZDN6YFFg7ZebKGDB+LXckOzPjpU=";
+    hash = "sha256-6cAAP61MO9qNJElzUUU8lRtp7cq/ztQzmvC2XOpzOGk=";
   };
 
-  vendorHash = "sha256-cWggtB2pv3RM67O9K/wDLczkU5SZrwGc0LJQ5emDptc=";
+  vendorHash = "sha256-AMqsuxGx35sX0DthNkcISRVJued0MdxltVhltr1EUVY=";
 
   doCheck = false;
 
