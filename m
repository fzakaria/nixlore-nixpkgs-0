From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] docker-credential-helpers: 0.9.13 -> 0.9.14
Date: Thu, 05 Feb 2026 16:52:28 +0000
Message-ID: <487343.patch.664c657827a0@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/664c657827a0388ce646dc9da5f54bd7e83e2996
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-credential-helpers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-helpers/package.nix b/pkgs/by-name/do/docker-credential-helpers/package.nix
index b97a34f91580..0f05c394b4f5 100644
--- a/pkgs/by-name/do/docker-credential-helpers/package.nix
+++ b/pkgs/by-name/do/docker-credential-helpers/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule rec {
   pname = "docker-credential-helpers";
-  version = "0.9.13";
+  version = "0.9.14";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildGoModule rec {
     owner = "docker";
     repo = "docker-credential-helpers";
     tag = "v${version}";
-    hash = "sha256-gmcxw09M/0PblXNDbmcYTJ24kyBNvWfq96ZFhReA2eA=";
+    hash = "sha256-LgITf+DrjD9oMoM58hf2v7Pv0hefRGrwYUINpgXXkvk=";
   };
 
   vendorHash = null;
