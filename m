From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] lichess-external-engine: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:39 +0000
Message-ID: <571869.patch.8f503cc46d48@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/8f503cc46d482451b12cc620038eb50e2da0d971
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-external-engine/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
index 5f4b459571c4..5bb1b00e08b3 100644
--- a/pkgs/by-name/li/lichess-external-engine/package.nix
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -16,8 +16,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-kelpSM7pfeIOXYOug/YkAgULYMyeDhm1fJX5v1n+vKE=";
   };
 
-  __structuredAttrs = true;
-
   dependencies = with python3Packages; [
     requests
   ];
