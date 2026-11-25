From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-fhsenv-bubblewrap: enable structuredAttrs for rootfs-builder
Date: Wed, 25 Nov 2026 17:14:17 +0000
Message-ID: <593168.patch.fd66a1944ab8@nixpkgs.nixlore.dev>
In-Reply-To: <593168@nixpkgs.nixlore.dev>
References: <593168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593168/commits/fd66a1944ab8dba5cb1d7e25a1d9fa7c60a19d9c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index 21316d47d5d2..cdf111c62ef7 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -214,6 +214,7 @@ let
     src = ./rootfs-builder;
     cargoLock.lockFile = ./rootfs-builder/Cargo.lock;
     doCheck = false;
+    __structuredAttrs = true;
   };
 
   rootfs =
