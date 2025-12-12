From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghstack: add shikanime to maintainers
Date: Fri, 12 Dec 2025 21:27:12 +0000
Message-ID: <470250.patch.dfc16bc4ae87@nixpkgs.nixlore.dev>
In-Reply-To: <470250@nixpkgs.nixlore.dev>
References: <470250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470250/commits/dfc16bc4ae87024cea0d0c1cdc1184f1a75c4fb7
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: Id68e4d607dbc2c9e3528b563dd1906236a6a6964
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
