From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpupad: fix build
Date: Mon, 17 Nov 2025 14:16:03 +0000
Message-ID: <462584.patch.eeb4aad22a09@nixpkgs.nixlore.dev>
In-Reply-To: <462584@nixpkgs.nixlore.dev>
References: <462584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462584/commits/eeb4aad22a09436807d68c9cdfbfc742651531a3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch b/pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch
index 945712009db1..6a1f7f6cb5d0 100644
--- a/pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch
+++ b/pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch
@@ -10,6 +10,7 @@ index a05c447..20a5c98 100644
 -    glslang::MachineIndependent glslang::GenericCodeGen glslang::glslang-default-resource-limits 
 +target_link_libraries(${PROJECT_NAME} PRIVATE glslang::glslang 
 +    glslang::glslang-default-resource-limits 
-     glslang::SPVRemapper glslang::SPIRV)
+-    glslang::SPVRemapper glslang::SPIRV)
++    glslang::SPIRV)
  
  # link SPIRV-Cross
