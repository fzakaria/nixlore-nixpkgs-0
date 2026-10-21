From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxshmfence: enable structuredAttrs
Date: Wed, 21 Oct 2026 21:39:57 +0000
Message-ID: <577033.patch.676c8b0f66bd@nixpkgs.nixlore.dev>
In-Reply-To: <577033@nixpkgs.nixlore.dev>
References: <577033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577033/commits/676c8b0f66bdcba9c8a2b9c1aeee7f8c8d840930
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxshmfence/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxshmfence/package.nix b/pkgs/by-name/li/libxshmfence/package.nix
index 1d771b05060b..47509ac913fc 100644
--- a/pkgs/by-name/li/libxshmfence/package.nix
+++ b/pkgs/by-name/li/libxshmfence/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Shared memory 'SyncFence' synchronization primitive library";
     longDescription = ''
