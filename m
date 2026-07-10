From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] steelix: expose unwrapped version
Date: Fri, 10 Jul 2026 08:49:30 +0000
Message-ID: <540253.patch.4e45072f038e@nixpkgs.nixlore.dev>
In-Reply-To: <540253@nixpkgs.nixlore.dev>
References: <540253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540253/commits/4e45072f038eb0d99787eefb61fe08aec339c4d1
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 25dbb27ffcca..3c939e4f01b5 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -75,6 +75,7 @@ in
 
       passthru = previousAttrs.passthru // {
         updateScript = ./update.sh;
+        unwrapped = steelix-unwrapped;
       };
     }
   )
