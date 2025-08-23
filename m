From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-language-server: use tag instead of rev
Date: Sat, 23 Aug 2025 03:06:25 +0000
Message-ID: <436061.patch.ae377cb981aa@nixpkgs.nixlore.dev>
In-Reply-To: <436061@nixpkgs.nixlore.dev>
References: <436061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436061/commits/ae377cb981aae1b9dbf1352ccd64544f5c64048f
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-language-server/package.nix b/pkgs/by-name/mc/mcp-language-server/package.nix
index 2d726fe5c046..9a5750c7d933 100644
--- a/pkgs/by-name/mc/mcp-language-server/package.nix
+++ b/pkgs/by-name/mc/mcp-language-server/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "isaacphi";
     repo = "mcp-language-server";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-T0wuPSShJqVW+CcQHQuZnh3JOwqUxAKv1OCHwZMr7KM=";
   };
 
