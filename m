From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tbls: 1.96.1 -> 1.97.0
Date: Thu, 19 Nov 2026 19:42:24 +0000
Message-ID: <590567.patch.b9050f49850e@nixpkgs.nixlore.dev>
In-Reply-To: <590567@nixpkgs.nixlore.dev>
References: <590567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590567/commits/b9050f49850ecbd207778172298fab62fe12be2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tb/tbls/package.nix b/pkgs/by-name/tb/tbls/package.nix
index f3e664cdc1fe..a0134613fdc1 100644
--- a/pkgs/by-name/tb/tbls/package.nix
+++ b/pkgs/by-name/tb/tbls/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tbls";
-  version = "1.96.1";
+  version = "1.97.0";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "tbls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FOjl35IBnklln9BYpoLUnq/uRYnAXZ9CH0aLnFtdb78=";
+    hash = "sha256-LgfHhZQFuHII56Hus+ur46utKcn+zFIdjS19kvhzLjo=";
   };
 
-  vendorHash = "sha256-4cQYUwxwgj0iDUFfNdT6P2E63Jfsxeg2BZCdo8cJnng=";
+  vendorHash = "sha256-jbM+Fnsq0z0ac860yYwfdWZYc4XLYV19W46sDNYHh98=";
 
   excludedPackages = [ "scripts/jsonschema" ];
 
