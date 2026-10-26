From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libconfig: enable strictDeps
Date: Mon, 26 Oct 2026 22:38:17 +0000
Message-ID: <579423.patch.89f8dc614eff@nixpkgs.nixlore.dev>
In-Reply-To: <579423@nixpkgs.nixlore.dev>
References: <579423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579423/commits/89f8dc614eff9076f467e9b042d3e5a4825d5262
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libconfig/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libconfig/package.nix b/pkgs/by-name/li/libconfig/package.nix
index d0c737104160..26d99990b2d0 100644
--- a/pkgs/by-name/li/libconfig/package.nix
+++ b/pkgs/by-name/li/libconfig/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5Z/7kC3Vcx1dTk+4HTuYlpdhX+q3Lf18MGGBZ7kaQu4=";
   };
 
+  strictDeps = true;
+
   inherit doCheck;
 
   configureFlags =
