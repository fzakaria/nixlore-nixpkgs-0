From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmalloc: add doCheck = true in checkPhase
Date: Thu, 08 Oct 2026 07:44:32 +0000
Message-ID: <571631.patch.995812629518@nixpkgs.nixlore.dev>
In-Reply-To: <571631@nixpkgs.nixlore.dev>
References: <571631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571631/commits/995812629518748ae9d7196b07b1a61680467b99
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snmalloc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
index be60134c981e..45fdb280a492 100644
--- a/pkgs/by-name/sn/snmalloc/package.nix
+++ b/pkgs/by-name/sn/snmalloc/package.nix
@@ -28,6 +28,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  doCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
