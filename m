From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libsepol: enable structuredAttrs
Date: Sat, 21 Nov 2026 16:25:57 +0000
Message-ID: <591376.patch.5aa873a928a6@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376/commits/5aa873a928a6b2bb68012d9aafad10b43563514a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsepol/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index bc1544bb4ea7..3f43825e79be 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "SELinux binary policy manipulation library";
     homepage = "https://github.com/SELinuxProject/selinux";
