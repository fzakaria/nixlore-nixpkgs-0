From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osinfo-db-tools: Use new project upstream URL
Date: Sat, 22 Aug 2026 23:51:21 +0000
Message-ID: <555549.patch.e9176a5d6cfc@nixpkgs.nixlore.dev>
In-Reply-To: <555549@nixpkgs.nixlore.dev>
References: <555549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555549/commits/e9176a5d6cfc35427ab198083cbf44df61e816e5
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osinfo-db-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osinfo-db-tools/package.nix b/pkgs/by-name/os/osinfo-db-tools/package.nix
index faf2aff4cdca..571d9640b821 100644
--- a/pkgs/by-name/os/osinfo-db-tools/package.nix
+++ b/pkgs/by-name/os/osinfo-db-tools/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.12.0";
 
   src = fetchurl {
-    url = "https://releases.pagure.org/libosinfo/osinfo-db-tools-${finalAttrs.version}.tar.xz";
+    url = "https://gitlab.com/api/v4/projects/libosinfo%2Fosinfo-db-tools/packages/generic/release-assets/v${finalAttrs.version}/osinfo-db-tools-${finalAttrs.version}.tar.xz";
     hash = "sha256-8zFfZ10Ydw8l3qjtBLILj8gO+wD2DDfuXoFfnDd25/M=";
   };
 
