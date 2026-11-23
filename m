From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-gcr: 2.2.1 -> 2.2.2
Date: Mon, 23 Nov 2026 08:00:24 +0000
Message-ID: <592001.patch.0ecf6aa4e4e2@nixpkgs.nixlore.dev>
In-Reply-To: <592001@nixpkgs.nixlore.dev>
References: <592001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592001/commits/0ecf6aa4e4e2e60259a5411ba6c25374f7bf791b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-credential-gcr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-gcr/package.nix b/pkgs/by-name/do/docker-credential-gcr/package.nix
index 58ecdce650eb..0fc19f73c3db 100644
--- a/pkgs/by-name/do/docker-credential-gcr/package.nix
+++ b/pkgs/by-name/do/docker-credential-gcr/package.nix
@@ -9,20 +9,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "docker-credential-gcr";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "docker-credential-gcr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6jvNF0L3vXyumfiNSLRwRqZeui8rgnO4h/rTmY7qVDA=";
+    hash = "sha256-o8A5RTcUJ4TBVNxu6QFb+y6dnMTv3mWzSQypAywvito=";
   };
 
   postPatch = ''
     rm -rf ./test
   '';
 
-  vendorHash = "sha256-gghmzq1eBMh+d5m5Ez6t3jxAc58NbLHr9F8vcYdOYSk=";
+  vendorHash = "sha256-CGSVmyne/yIiRqEky5UjiA6hq+fn96wvnLcEu7u14rs=";
 
   env.CGO_ENABLED = 0;
 
