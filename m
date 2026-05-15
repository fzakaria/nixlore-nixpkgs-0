From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: 580.159.03 -> 580.159.04
Date: Fri, 15 May 2026 09:13:08 +0000
Message-ID: <520219.c4458521671@nixpkgs.nixlore.dev>
In-Reply-To: <520219@nixpkgs.nixlore.dev>
References: <520219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520219#issuecomment-4458521671
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Persistenced 580.159.04 was packaged with the redist `nvidia-driver`, comparing the source code with the previous release shows no functional changes:

```patch
diff --git a/./result/version.mk b/nix/store/kw369d2pqapjkvgck6gvm455637km9ig-nvidia_driver-linux-x86_64-580.159.04-archive.tar.xz/src/nvidia-persistenced/version.mk
index 40a7e940661b..c27ee246cdc6 100644
--- a/./result/version.mk
+++ b/nix/store/kw369d2pqapjkvgck6gvm455637km9ig-nvidia_driver-linux-x86_64-580.159.04-archive.tar.xz/src/nvidia-persistenced/version.mk
@@ -1,5 +1,5 @@
-NVIDIA_VERSION = 580.159.03
-NVIDIA_NVID_VERSION = 580.159.03
+NVIDIA_VERSION = 580.159.04
+NVIDIA_NVID_VERSION = 580.159.04
 NVIDIA_NVID_EXTRA = 
 
 # This file.
```
