From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: relax requests deps
Date: Sat, 25 Apr 2026 10:11:02 +0000
Message-ID: <513327.patch.4b4b5a777e24@nixpkgs.nixlore.dev>
In-Reply-To: <513327@nixpkgs.nixlore.dev>
References: <513327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513327/commits/4b4b5a777e24da6dc3431a052266f7d99c53dd50
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 5bdca52f8b5f..e40a0f317c87 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication rec {
     "rich"
     "argcomplete"
     "supabase"
+    "requests"
   ];
 
   dependencies =
