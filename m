From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdaemon: enable strictDeps
Date: Tue, 27 Oct 2026 11:51:14 +0000
Message-ID: <579631.patch.6c1e9b3dba5a@nixpkgs.nixlore.dev>
In-Reply-To: <579631@nixpkgs.nixlore.dev>
References: <579631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579631/commits/6c1e9b3dba5a5d7d9d86e0ec82a7f0b76815b10f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdaemon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdaemon/package.nix b/pkgs/by-name/li/libdaemon/package.nix
index e71e21ebdc2c..39d273d58f1c 100644
--- a/pkgs/by-name/li/libdaemon/package.nix
+++ b/pkgs/by-name/li/libdaemon/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./fix-includes.patch ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--disable-lynx"
   ]
