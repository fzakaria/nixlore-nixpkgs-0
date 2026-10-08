From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] clickable: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:45 +0000
Message-ID: <571869.patch.11a7efdff2d3@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/11a7efdff2d30068e7a65fb4289b18d341f49a57
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickable/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
index f0b2f1cbc9fa..251160916c89 100644
--- a/pkgs/by-name/cl/clickable/package.nix
+++ b/pkgs/by-name/cl/clickable/package.nix
@@ -21,8 +21,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-OCwGaV4IsX2Tcd8vcCZ+hYrCHuq9ADm3O81UdH3roAA=";
   };
 
-  __structuredAttrs = true;
-
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
