From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocmPackages.migraphx: update to accept clr.localGpuTargets
Date: Sat, 03 Oct 2026 11:54:41 +0000
Message-ID: <569774.patch.83e48913807a@nixpkgs.nixlore.dev>
In-Reply-To: <569774@nixpkgs.nixlore.dev>
References: <569774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569774/commits/83e48913807a176ff3cf825d5d257d6af32b1add
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/migraphx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/migraphx/default.nix b/pkgs/development/rocm-modules/migraphx/default.nix
index 1949418bca41..46a10236f816 100644
--- a/pkgs/development/rocm-modules/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/migraphx/default.nix
@@ -35,7 +35,7 @@
   writableTmpDirAsHomeHook,
   buildDocs ? false,
   buildTests ? false,
-  gpuTargets ? clr.gpuTargets,
+  gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
 }:
 
 let
