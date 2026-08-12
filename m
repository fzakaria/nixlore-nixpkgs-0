From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libgpg-error: enable structuredAttrs
Date: Wed, 12 Aug 2026 18:06:21 +0000
Message-ID: <551973.patch.45f7b0799338@nixpkgs.nixlore.dev>
In-Reply-To: <551973@nixpkgs.nixlore.dev>
References: <551973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551973/commits/45f7b0799338552deb2df08c7fdffe77eafb85f0
X-GitHub-Login: SFrijters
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
