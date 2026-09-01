From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libck: fix RISC-V platform flag
Date: Tue, 01 Sep 2026 18:42:47 +0000
Message-ID: <558882.patch.5efc9ec39290@nixpkgs.nixlore.dev>
In-Reply-To: <558882@nixpkgs.nixlore.dev>
References: <558882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558882/commits/5efc9ec3929033f3f0305fa0aebe11d9b3c72826
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libck/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libck/package.nix b/pkgs/by-name/li/libck/package.nix
index 7a645825c3f5..8a0bf0557257 100644
--- a/pkgs/by-name/li/libck/package.nix
+++ b/pkgs/by-name/li/libck/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
           "COMPILER=gcc"
   '';
 
-  configureFlags = [ "--platform=${stdenv.hostPlatform.parsed.cpu.name}}" ];
+  configureFlags = [ "--platform=${stdenv.hostPlatform.parsed.cpu.name}" ];
 
   dontDisableStatic = true;
 
