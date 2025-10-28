From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] team-list: rename rocm-maintainers to rocm
Date: Tue, 28 Oct 2025 10:34:58 +0000
Message-ID: <456422.patch.1cf1500e081a@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/1cf1500e081a106e89e863f5758a3a0b10447f45
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28f3b3d5ba5183780f850597c0f023c96ef54ec0)
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1ff7ae963868..d7f557180234 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1101,7 +1101,7 @@ with lib.maintainers;
       LunNova
       mschwaig
     ];
-    githubTeams = [ "rocm-maintainers" ];
+    githubTeams = [ "rocm" ];
     scope = "Maintain ROCm and related packages.";
     shortName = "ROCm";
   };
