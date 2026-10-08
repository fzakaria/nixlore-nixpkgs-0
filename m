From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] cai: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:40 +0000
Message-ID: <571869.patch.ddef23bb7195@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/ddef23bb7195f4ac5515e022907d4a8965ba9dcf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cai/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/cai/package.nix b/pkgs/by-name/ca/cai/package.nix
index 2bc457a2ccfd..1cd531a8d803 100644
--- a/pkgs/by-name/ca/cai/package.nix
+++ b/pkgs/by-name/ca/cai/package.nix
@@ -11,8 +11,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.1.5-unstable-2026-06-05";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "aliasrobotics";
     repo = "cai";
