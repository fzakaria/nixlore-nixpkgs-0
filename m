From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/59] whisp: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:22 +0000
Message-ID: <584769.patch.01f00aebad64@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/01f00aebad64d61db176141ce4a99f01a2315fc8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisp/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
index e9caf97dba9e..e2aedcf2766e 100644
--- a/pkgs/by-name/wh/whisp/package.nix
+++ b/pkgs/by-name/wh/whisp/package.nix
@@ -60,8 +60,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     )
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Scratchpad inspired by the 'anti-note' philosophy";
     longDescription = ''
