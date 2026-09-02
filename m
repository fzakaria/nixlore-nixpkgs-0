From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] optee-os: enable __structuredAttrs
Date: Wed, 02 Sep 2026 23:15:30 +0000
Message-ID: <559318.patch.b7a837268b35@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/b7a837268b351aabe86960ad7185d3f6a10c933d
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by nixpkgs-vet NPV-166 for new packages. This applies to all
instances built via buildOptee, including the existing QEMU ones.

Assisted-by: Claude Code with DeepSeek v4 Pro
---
 pkgs/misc/optee-os/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index e3ae0d25a8d8..416e87b3dd46 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -55,6 +55,7 @@ let
         ];
 
         strictDeps = true;
+        __structuredAttrs = true;
 
         enableParallelBuilding = true;
 
