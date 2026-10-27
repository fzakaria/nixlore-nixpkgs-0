From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certigo: 1.18.1 -> 1.18.2
Date: Tue, 27 Oct 2026 00:57:40 +0000
Message-ID: <579473.patch.638f37f6dff2@nixpkgs.nixlore.dev>
In-Reply-To: <579473@nixpkgs.nixlore.dev>
References: <579473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579473/commits/638f37f6dff2e3f5a84d1b3cf0bc0312f016377f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certigo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certigo/package.nix b/pkgs/by-name/ce/certigo/package.nix
index e935b739957f..24c08af5bc24 100644
--- a/pkgs/by-name/ce/certigo/package.nix
+++ b/pkgs/by-name/ce/certigo/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "certigo";
-  version = "1.18.1";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "square";
     repo = "certigo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2m+uO/jxwWdutry859Y6IdNJpXjjkrlJ+LJrjS616Y=";
+    hash = "sha256-4nGPgtysa3u+lkMmc2H57ShK47y6T3AHEyhXecrrpUk=";
   };
 
-  vendorHash = "sha256-u10YSa2xFswJk/2iC7eyfQ51oTaa30/6JA5aLk5021k=";
+  vendorHash = "sha256-LpLnWB5SIouPhXAX8moijZnU4l/dNnQXXEQXYYxyMa4=";
 
   meta = {
     description = "Utility to examine and validate certificates in a variety of formats";
