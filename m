From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] aw-watcher-steam: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:31 +0000
Message-ID: <571869.patch.4f9d3a932d91@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/4f9d3a932d9174f351a99277987887f14f02344f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aw-watcher-steam/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aw/aw-watcher-steam/package.nix b/pkgs/by-name/aw/aw-watcher-steam/package.nix
index 791bd9909a21..c3761b792fe4 100644
--- a/pkgs/by-name/aw/aw-watcher-steam/package.nix
+++ b/pkgs/by-name/aw/aw-watcher-steam/package.nix
@@ -9,7 +9,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "aw-watcher-steam";
   version = "0-unstable-2025-06-16";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Edwardsoen";
