From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] streamrip: remove redundant strictDeps
Date: Wed, 07 Oct 2026 18:13:03 +0000
Message-ID: <571451.patch.95ed29d46b6c@nixpkgs.nixlore.dev>
In-Reply-To: <571451@nixpkgs.nixlore.dev>
References: <571451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571451/commits/95ed29d46b6c619fef8a4e0b37b6c24348648a01
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication already sets this.
---
 pkgs/by-name/st/streamrip/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/st/streamrip/package.nix b/pkgs/by-name/st/streamrip/package.nix
index 8c67fcc18d0c..39bfa3a62e34 100644
--- a/pkgs/by-name/st/streamrip/package.nix
+++ b/pkgs/by-name/st/streamrip/package.nix
@@ -12,7 +12,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "streamrip";
   version = "2.2.0";
   pyproject = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "nathom";
