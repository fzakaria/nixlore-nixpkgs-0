From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] team-list: rename rocm-maintainers to rocm
Date: Sat, 20 Sep 2025 18:47:05 +0000
Message-ID: <444734.patch.28f3b3d5ba51@nixpkgs.nixlore.dev>
In-Reply-To: <444734@nixpkgs.nixlore.dev>
References: <444734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444734/commits/28f3b3d5ba5183780f850597c0f023c96ef54ec0
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9315a5de7c33..a98771ec30c9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1125,7 +1125,7 @@ with lib.maintainers;
       LunNova
       mschwaig
     ];
-    githubTeams = [ "rocm-maintainers" ];
+    githubTeams = [ "rocm" ];
     scope = "Maintain ROCm and related packages.";
     shortName = "ROCm";
   };
