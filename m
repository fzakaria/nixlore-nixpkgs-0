From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librelane: address review from GaetanLepage
Date: Wed, 12 Aug 2026 11:57:47 +0000
Message-ID: <551846.patch.73a8c5c65fec@nixpkgs.nixlore.dev>
In-Reply-To: <551846@nixpkgs.nixlore.dev>
References: <551846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551846/commits/73a8c5c65fecf4f27c2a54a818b19a244acaba08
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add __structuredAttrs = true.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/li/librelane/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index 77427b7ade4f..0366d6972d3b 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "librelane";
   version = "3.0.8";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "librelane";
