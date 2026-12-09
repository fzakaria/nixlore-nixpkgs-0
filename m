From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libvirt: enable structuredAttrs
Date: Wed, 09 Dec 2026 22:30:11 +0000
Message-ID: <600058.patch.3960acfd76dd@nixpkgs.nixlore.dev>
In-Reply-To: <600058@nixpkgs.nixlore.dev>
References: <600058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600058/commits/3960acfd76dd308cf8ebccfb489b34346df75069
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 67d42632d231..f38509fe4e1a 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -407,6 +407,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.libvirtd = nixosTests.libvirtd;
 
+  structuredAttrs = true;
+
   meta = {
     description = "Toolkit to interact with the virtualization capabilities of recent versions of Linux and other OSes";
     homepage = "https://libvirt.org/";
