From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] technitium-dns-server-library: fix src.tag
Date: Tue, 20 Oct 2026 17:56:04 +0000
Message-ID: <576490.patch.bad73281f816@nixpkgs.nixlore.dev>
In-Reply-To: <576490@nixpkgs.nixlore.dev>
References: <576490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576490/commits/bad73281f816cad3642eef8bf919251974cabd99
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/technitium-dns-server-library/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
index d896d4980d2c..65a2be50cc06 100644
--- a/pkgs/by-name/te/technitium-dns-server-library/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server-library/package.nix
@@ -13,7 +13,7 @@ buildDotnetModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "TechnitiumSoftware";
     repo = "TechnitiumLibrary";
-    tag = "dns-server-${finalAttrs.version}";
+    tag = "dns-server-v${finalAttrs.version}";
     hash = "sha256-fb5o4AlKFU/oPypD7T3sNoUdY7nHS4skGovDSLNzpI0=";
   };
 
