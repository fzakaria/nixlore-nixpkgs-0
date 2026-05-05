From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/93] davinci-resolve: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:11 +0000
Message-ID: <516961.patch.bb7217832212@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/bb7217832212b62c913868d310e417e61070c029
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index ca2402d4e1ed..841fd77cf89c 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -72,7 +72,7 @@ let
       ];
 
       src =
-        runCommandLocal "${pname}-src.zip"
+        runCommandLocal "davinci-resolve-src.zip"
           rec {
             outputHashMode = "recursive";
             outputHashAlgo = "sha256";
