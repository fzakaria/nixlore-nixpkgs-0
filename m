From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libfido2: enable strictDeps
Date: Fri, 04 Dec 2026 14:30:07 +0000
Message-ID: <597514.patch.d41b572d06a9@nixpkgs.nixlore.dev>
In-Reply-To: <597514@nixpkgs.nixlore.dev>
References: <597514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597514/commits/d41b572d06a9ad3d9cad743aa2d6b3961eefbf6f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfido2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libfido2/package.nix b/pkgs/by-name/li/libfido2/package.nix
index e916ed518b2f..0ae4fba24380 100644
--- a/pkgs/by-name/li/libfido2/package.nix
+++ b/pkgs/by-name/li/libfido2/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  strictDeps = true;
+
   doInstallCheck = true;
 
   # Required for FreeBSD
