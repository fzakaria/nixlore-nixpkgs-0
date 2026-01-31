From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-latex: 0-unstable-2025-04-04 -> firstrelease
Date: Sat, 31 Jan 2026 12:37:50 +0000
Message-ID: <485609.patch.0da0e5c0e277@nixpkgs.nixlore.dev>
In-Reply-To: <485609@nixpkgs.nixlore.dev>
References: <485609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485609/commits/0da0e5c0e2779064fd18a23189ef168627fff8e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-latex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rime-latex/package.nix b/pkgs/by-name/ri/rime-latex/package.nix
index 3f9ac9a86cdb..ddff86976507 100644
--- a/pkgs/by-name/ri/rime-latex/package.nix
+++ b/pkgs/by-name/ri/rime-latex/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rime-latex";
-  version = "0-unstable-2025-04-04";
+  version = "firstrelease";
 
   src = fetchFromGitHub {
     owner = "shenlebantongying";
