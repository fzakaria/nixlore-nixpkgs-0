From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghstack: add shikanime to maintainers
Date: Sat, 13 Dec 2025 03:18:22 +0000
Message-ID: <470338.patch.b8c5512d6c17@nixpkgs.nixlore.dev>
In-Reply-To: <470338@nixpkgs.nixlore.dev>
References: <470338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470338/commits/b8c5512d6c179ef4e0eaad71ff1d49fa9d7c5373
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: Id68e4d607dbc2c9e3528b563dd1906236a6a6964
(cherry picked from commit dfc16bc4ae87024cea0d0c1cdc1184f1a75c4fb7)
---
 pkgs/by-name/gh/ghstack/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
index 9e8ef3e0b628..4b35fb78c404 100644
--- a/pkgs/by-name/gh/ghstack/package.nix
+++ b/pkgs/by-name/gh/ghstack/package.nix
@@ -38,7 +38,10 @@ python3.pkgs.buildPythonApplication rec {
     description = "Submit stacked diffs to GitHub on the command line";
     homepage = "https://github.com/ezyang/ghstack";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ munksgaard ];
+    maintainers = with lib.maintainers; [
+      munksgaard
+      shikanime
+    ];
     mainProgram = "ghstack";
   };
 }
