From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] osrm-backend: 26.4.0 -> 26.4.1
Date: Sat, 18 Apr 2026 14:41:52 +0000
Message-ID: <511163.patch.92da7d3a9dd1@nixpkgs.nixlore.dev>
In-Reply-To: <511163@nixpkgs.nixlore.dev>
References: <511163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511163/commits/92da7d3a9dd1d85743f2a8c23a7c4c9b454cc9dd
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Project-OSRM/osrm-backend/compare/v26.4.0...v26.4.1

Changelog: https://github.com/Project-OSRM/osrm-backend/releases/tag/v26.4.1
---
 pkgs/by-name/os/osrm-backend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
index cc49ba975216..1fb7911daf5c 100644
--- a/pkgs/by-name/os/osrm-backend/package.nix
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -20,13 +20,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osrm-backend";
-  version = "26.4.0";
+  version = "26.4.1";
 
   src = fetchFromGitHub {
     owner = "Project-OSRM";
     repo = "osrm-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DV0oy++PrOwbybFEFRWnNxGfYshgsqDaHrHuVoTlIXE=";
+    hash = "sha256-/oJ+vhx1nQ0YVxOzQ9hMDVcXTPraCQ6q0KVjUYtpCLw=";
   };
 
   nativeBuildInputs = [
