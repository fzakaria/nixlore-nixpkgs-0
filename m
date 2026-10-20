From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libxcb-errors: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:12:09 +0000
Message-ID: <576346.patch.f8ba7340a884@nixpkgs.nixlore.dev>
In-Reply-To: <576346@nixpkgs.nixlore.dev>
References: <576346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576346/commits/f8ba7340a8847b583d3182188b71fcb1cd0f17bd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb-errors/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcb-errors/package.nix b/pkgs/by-name/li/libxcb-errors/package.nix
index 3d99837da508..33b7329ed88c 100644
--- a/pkgs/by-name/li/libxcb-errors/package.nix
+++ b/pkgs/by-name/li/libxcb-errors/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "XCB utility library that gives human readable names to error, event & request codes";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcb-errors";
