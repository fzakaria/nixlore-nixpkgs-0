From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d{1,2}x-rebirth-full: set pname and version instead of name
Date: Mon, 26 Jan 2026 09:53:42 +0000
Message-ID: <483927.patch.7372b56d0e64@nixpkgs.nixlore.dev>
In-Reply-To: <483927@nixpkgs.nixlore.dev>
References: <483927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483927/commits/7372b56d0e64340a29840ce12dd95abff59a274c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxx-rebirth/full.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dx/dxx-rebirth/full.nix b/pkgs/by-name/dx/dxx-rebirth/full.nix
index 98c07f09e92b..9fc8f73a64f3 100644
--- a/pkgs/by-name/dx/dxx-rebirth/full.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/full.nix
@@ -11,7 +11,8 @@ let
   generic =
     ver: assets:
     stdenv.mkDerivation {
-      name = "d${toString ver}x-rebirth-full-${assets.version}";
+      pname = "d${toString ver}x-rebirth-full";
+      inherit (assets) version;
 
       nativeBuildInputs = [ makeWrapper ];
 
