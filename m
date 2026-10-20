From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libxcb-util: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:12:05 +0000
Message-ID: <576346.patch.4b175461d94c@nixpkgs.nixlore.dev>
In-Reply-To: <576346@nixpkgs.nixlore.dev>
References: <576346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576346/commits/4b175461d94cfb73decc35ec98db0eb0bf8801d6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb-util/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcb-util/package.nix b/pkgs/by-name/li/libxcb-util/package.nix
index 136c827b0f95..f1d2b66e5b5d 100644
--- a/pkgs/by-name/li/libxcb-util/package.nix
+++ b/pkgs/by-name/li/libxcb-util/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "XCB utility libraries";
     longDescription = ''
