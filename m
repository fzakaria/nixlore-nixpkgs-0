From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] sidequest: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:53 +0000
Message-ID: <559749.patch.e718e445fbbc@nixpkgs.nixlore.dev>
In-Reply-To: <559749@nixpkgs.nixlore.dev>
References: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749/commits/e718e445fbbc8612d726d4b1e6b210ed453b04c9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidequest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 48f318d1e4bd..810be2a266e1 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -150,6 +150,6 @@ buildFHSEnv {
       rvolosatovs
     ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "SideQuest";
+    mainProgram = "sidequest";
   };
 }
