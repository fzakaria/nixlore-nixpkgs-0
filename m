From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libaec: enable strictDeps
Date: Wed, 04 Nov 2026 19:53:45 +0000
Message-ID: <583301.patch.122c7e64f41a@nixpkgs.nixlore.dev>
In-Reply-To: <583301@nixpkgs.nixlore.dev>
References: <583301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583301/commits/122c7e64f41a47ef8c034b57454206c9a5b6a474
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libaec/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libaec/package.nix b/pkgs/by-name/li/libaec/package.nix
index 3b7b1768c93b..c8ace8c431e3 100644
--- a/pkgs/by-name/li/libaec/package.nix
+++ b/pkgs/by-name/li/libaec/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   meta = {
