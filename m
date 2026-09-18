From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] cecdaemon: remove redundant strictDeps, __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:50 +0000
Message-ID: <564651.patch.2a70a23535a6@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/2a70a23535a64c7858d1ef8d26172eac7a357267
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cecdaemon/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ce/cecdaemon/package.nix b/pkgs/by-name/ce/cecdaemon/package.nix
index 2194ff8e7b0c..84b2b71c816f 100644
--- a/pkgs/by-name/ce/cecdaemon/package.nix
+++ b/pkgs/by-name/ce/cecdaemon/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication {
   pname = "cecdaemon";
   version = "1.0.0-unstable-2025-11-12";
   pyproject = true;
-  __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "simons-public";
