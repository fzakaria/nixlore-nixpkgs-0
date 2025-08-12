From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.0.2 -> 10.1.0
Date: Tue, 12 Aug 2025 09:55:50 +0000
Message-ID: <428258.c3178639927@nixpkgs.nixlore.dev>
In-Reply-To: <428258@nixpkgs.nixlore.dev>
References: <428258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428258#issuecomment-3178639927
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index f0cb82b8d124..0adbddeb6983 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -144,11 +144,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils"
     + lib.optionalString userOnly "-user";
-  version = "10.1.0-rc1";
+  version = "10.1.0-rc2";
 
   src = fetchurl {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-iSaA8bcis50Pr9fgLtRId1piOS0E1CHzCoxp3SZwcbI=";
+    hash = "sha256-/UaK4rnroO9XUfI5OCpOhOmi6Oe3I/Ps05jIwZ+HmyM=";
   };
```

@alyssais  this builds and runs on x86 and aarch64 nvidia orin targets.
