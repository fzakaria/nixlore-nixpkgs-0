From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libproxy: enable strictDeps
Date: Fri, 20 Nov 2026 12:05:36 +0000
Message-ID: <590833.patch.b1f4ee63a646@nixpkgs.nixlore.dev>
In-Reply-To: <590833@nixpkgs.nixlore.dev>
References: <590833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590833/commits/b1f4ee63a6466cb7447cd76a8e8b06fc4f3d9ee3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libproxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libproxy/package.nix b/pkgs/by-name/li/libproxy/package.nix
index 640beee9e97e..5397e4e0d688 100644
--- a/pkgs/by-name/li/libproxy/package.nix
+++ b/pkgs/by-name/li/libproxy/package.nix
@@ -88,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     # Prevent installing commit hook.
     "-Drelease=true"
