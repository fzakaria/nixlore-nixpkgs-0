From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globalping-cli: 1.6.1 -> 1.7.0
Date: Sat, 21 Nov 2026 23:11:03 +0000
Message-ID: <591517.patch.7355edba0790@nixpkgs.nixlore.dev>
In-Reply-To: <591517@nixpkgs.nixlore.dev>
References: <591517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591517/commits/7355edba0790e3020c542d0459252744c5270287
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globalping-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/globalping-cli/package.nix b/pkgs/by-name/gl/globalping-cli/package.nix
index 29086f5d09fb..c0f501523405 100644
--- a/pkgs/by-name/gl/globalping-cli/package.nix
+++ b/pkgs/by-name/gl/globalping-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "globalping-cli";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "jsdelivr";
     repo = "globalping-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+WsMrA/OI82IQrmN8LpW1jzZjM3M6GU0PYc9aowZclE=";
+    hash = "sha256-FReil6gaz0mZFz216aQ0G5ghl6C6e8hSPbo16pHYwgg=";
   };
 
   vendorHash = "sha256-HFgWH6kcCv3voyiWkcaNiK3NvnQlgop9DLC1o0xeSN0=";
