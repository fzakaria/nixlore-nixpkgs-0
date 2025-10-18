From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libxls: enable checks
Date: Sat, 18 Oct 2025 22:26:26 +0000
Message-ID: <453347.patch.f12bc4f11999@nixpkgs.nixlore.dev>
In-Reply-To: <453347@nixpkgs.nixlore.dev>
References: <453347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453347/commits/f12bc4f119999c91aed02fbccd861c24441d28aa
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxls/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxls/package.nix b/pkgs/by-name/li/libxls/package.nix
index ac0e763e341c..5a2eeda71610 100644
--- a/pkgs/by-name/li/libxls/package.nix
+++ b/pkgs/by-name/li/libxls/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+
   meta = with lib; {
     description = "Extract Cell Data From Excel xls files";
     homepage = "https://github.com/libxls/libxls";
