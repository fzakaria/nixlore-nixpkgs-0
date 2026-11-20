From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libxcomposite: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:06:07 +0000
Message-ID: <590940.patch.b42645b5d97a@nixpkgs.nixlore.dev>
In-Reply-To: <590940@nixpkgs.nixlore.dev>
References: <590940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590940/commits/b42645b5d97a9baacec8bbab9eb449f7c31617b2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcomposite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxcomposite/package.nix b/pkgs/by-name/li/libxcomposite/package.nix
index 8094f0e168ed..8c9437d46d87 100644
--- a/pkgs/by-name/li/libxcomposite/package.nix
+++ b/pkgs/by-name/li/libxcomposite/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Client library for the Composite extension to the X11 protocol";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcomposite";
