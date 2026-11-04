From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] maintainers/teams: record cuda with Connor
Date: Wed, 04 Nov 2026 23:18:42 +0000
Message-ID: <583373.patch.d0ea3313614f@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373/commits/d0ea3313614f14049ac6290510fea8d2d2776c23
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9933379fa591..7bab3706608f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -179,11 +179,11 @@ with lib.maintainers;
     shortName = "Cosmopolitan";
   };
 
-  # Restoration for 2022
   cuda = {
     shortName = "CUDA";
     members = [
       SomeoneSerge
+      connorbaker
       # samuela?
       # Kevin?
       # Fridh?
@@ -198,7 +198,10 @@ with lib.maintainers;
     ];
 
     scope = ''
-      Supporting GPU-Accelerated Scientific Computing
+      Supporting GPU-Accelerated Scientific Computing.
+      Package CUDA-enabled packages.
+
+      Accidental: find out whether non-owner employee maintainers are compatible with volunteer maintainers.
 
       Resolve patchelf exception and NVIDIA ghosting problems.
       Resolve unfree cache problem.
