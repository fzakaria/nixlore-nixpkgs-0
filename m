From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libao: enable strictDeps, structuredAttrs
Date: Fri, 04 Dec 2026 15:03:29 +0000
Message-ID: <597532.patch.2f12d9f6984b@nixpkgs.nixlore.dev>
In-Reply-To: <597532@nixpkgs.nixlore.dev>
References: <597532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597532/commits/2f12d9f6984b4205b07f121aa149ccc021b88f8a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libao/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libao/package.nix b/pkgs/by-name/li/libao/package.nix
index 847a6db4abf3..258a5220743b 100644
--- a/pkgs/by-name/li/libao/package.nix
+++ b/pkgs/by-name/li/libao/package.nix
@@ -57,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   meta = {
