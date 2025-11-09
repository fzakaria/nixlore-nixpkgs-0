From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] minio: 2025-07-23T15-54-02Z -> 2025-09-07T16-13-09Z
Date: Sun, 09 Nov 2025 16:03:31 +0000
Message-ID: <460090.patch.cd2ce1aab67a@nixpkgs.nixlore.dev>
In-Reply-To: <460090@nixpkgs.nixlore.dev>
References: <460090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460090/commits/cd2ce1aab67a72dd42a0cd103073219716cd1fe3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/minio/minio/releases/tag/RELEASE.2025-09-07T16-13-09Z
Signed-off-by: misilelab <misileminecord@gmail.com>
(cherry picked from commit ff6b7e46be5ed56e246d44fd7d038e62e3f41c97)
---
 pkgs/servers/minio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 430f5a6574fa..64ae1151400e 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -30,16 +30,16 @@ let
 in
 buildGoModule rec {
   pname = "minio";
-  version = "2025-07-23T15-54-02Z";
+  version = "2025-09-07T16-13-09Z";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "minio";
     rev = "RELEASE.${version}";
-    hash = "sha256-hBkWekmzTuvA8aiUrZjQXFEDB2+vT42bBy9fl9iXBlo=";
+    hash = "sha256-0IVxxeM+h3josP+wnS3q4Nrmd3fT9V+KlHxlwz3QyIQ=";
   };
 
-  vendorHash = "sha256-XxvSTdHC8l3EwRP8odtcyGv9dlCTCl9dho8BOg6J8zY=";
+  vendorHash = "sha256-JrDLUVGtwYqwwB+Suutewi6snHyIpG3DOnDn5O0C+L0=";
 
   doCheck = false;
 
