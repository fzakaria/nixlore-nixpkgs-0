From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahoy: 2.5.0 -> 3.0.1
Date: Wed, 23 Sep 2026 04:12:51 +0000
Message-ID: <566075.patch.1e46f81803aa@nixpkgs.nixlore.dev>
In-Reply-To: <566075@nixpkgs.nixlore.dev>
References: <566075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566075/commits/1e46f81803aae39670ce53d287d882ad9ac41d47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index b51c95a77f5d..e584cff6aac8 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ahoy";
-  version = "2.5.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "ahoy-cli";
     repo = "ahoy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HBR35sr5WY8bnGmFm5V4ut7AJJj+nSRiJUri4XxycCI=";
+    hash = "sha256-zHtM9B7+hRe4GVUY58j8iW1OXzBrkiny5kclLjuVutw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/v2";
