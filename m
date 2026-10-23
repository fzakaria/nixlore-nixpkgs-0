From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghtkn: 0.4.1 -> 0.4.2
Date: Fri, 23 Oct 2026 16:52:00 +0000
Message-ID: <577945.patch.922d014c302e@nixpkgs.nixlore.dev>
In-Reply-To: <577945@nixpkgs.nixlore.dev>
References: <577945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577945/commits/922d014c302e2a3ba8ca8a268ea2fb52eb7374b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghtkn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghtkn/package.nix b/pkgs/by-name/gh/ghtkn/package.nix
index afff767654a6..d0df8943328c 100644
--- a/pkgs/by-name/gh/ghtkn/package.nix
+++ b/pkgs/by-name/gh/ghtkn/package.nix
@@ -10,17 +10,17 @@
 
 buildGo127Module (finalAttrs: {
   pname = "ghtkn";
-  version = "0.4.1";
+  version = "0.4.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "ghtkn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EtILxa6d6kmsd/6DykGqfokc3rrsXzf7ciettCkgo5E=";
+    hash = "sha256-qRlS/osV2K6p51qj2CCONB5qdy+plMjMBwE7klHiPOE=";
   };
 
-  vendorHash = "sha256-oA9US4CoGZrkhyVCiDooV5PkTV9akDUtcSqguc+4sEk=";
+  vendorHash = "sha256-AGoHsstyvCxe0i2xzwdTLvWGtl2x6z0gn6aQlbA4KBA=";
 
   ldflags = [ "-X=main.version=${finalAttrs.version}" ];
 
