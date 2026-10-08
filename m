From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] ntdswolf: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:59 +0000
Message-ID: <571869.patch.736dd41b47f8@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/736dd41b47f8e77c6bd4dbeb9b5e365fe7d8beb3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntdswolf/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntdswolf/package.nix b/pkgs/by-name/nt/ntdswolf/package.nix
index 68028d2fb608..c9317259f2da 100644
--- a/pkgs/by-name/nt/ntdswolf/package.nix
+++ b/pkgs/by-name/nt/ntdswolf/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.6.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "StrongWind1";
     repo = "NTDSWolf";
