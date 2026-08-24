From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] libgpg-error: enable structuredAttrs
Date: Mon, 24 Aug 2026 09:35:10 +0000
Message-ID: <556004.patch.0cfc24fb19e0@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/0cfc24fb19e07e40649ec5e1966ae183dd8a5230
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgpg-error/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
index a0ceefab9a48..849871059b64 100644
--- a/pkgs/by-name/li/libgpg-error/package.nix
+++ b/pkgs/by-name/li/libgpg-error/package.nix
@@ -102,6 +102,8 @@ stdenv.mkDerivation (
 
     doCheck = true; # not cross
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://www.gnupg.org/software/libgpg-error/index.html";
       changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgpg-error.git;a=blob;f=NEWS;hb=refs/tags/libgpg-error-${version}";
