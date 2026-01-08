From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jqfmt: 0-unstable-2025-07-28 -> 0.1.0-unstable-2025-07-28
Date: Thu, 08 Jan 2026 09:39:41 +0000
Message-ID: <478012.patch.5da994f3fa32@nixpkgs.nixlore.dev>
In-Reply-To: <478012@nixpkgs.nixlore.dev>
References: <478012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478012/commits/5da994f3fa3259cfee049662a32e5fc355baeb13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jqfmt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jq/jqfmt/package.nix b/pkgs/by-name/jq/jqfmt/package.nix
index 2b061f39d9d1..9ecd695049a3 100644
--- a/pkgs/by-name/jq/jqfmt/package.nix
+++ b/pkgs/by-name/jq/jqfmt/package.nix
@@ -6,7 +6,7 @@
 }:
 buildGoModule {
   pname = "jqfmt";
-  version = "0-unstable-2025-07-28";
+  version = "0.1.0-unstable-2025-07-28";
 
   src = fetchFromGitHub {
     owner = "noperator";
