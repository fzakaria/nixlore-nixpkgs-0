From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libajantv2: enable strictDeps
Date: Sat, 05 Dec 2026 14:24:49 +0000
Message-ID: <597947.patch.db1c0410e591@nixpkgs.nixlore.dev>
In-Reply-To: <597947@nixpkgs.nixlore.dev>
References: <597947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597947/commits/db1c0410e5910ae861d9a7fef8e4a7d002987029
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libajantv2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
index eb7bfc656ddc..486040f1e030 100644
--- a/pkgs/by-name/li/libajantv2/package.nix
+++ b/pkgs/by-name/li/libajantv2/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtmultimedia
   ];
 
+  strictDeps = true;
+
   dontWrapQtApps = true;
 
   cmakeFlags = [
