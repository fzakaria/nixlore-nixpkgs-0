From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol4: fix build
Date: Sun, 13 Sep 2026 23:31:31 +0000
Message-ID: <563037.patch.15869ee60ebf@nixpkgs.nixlore.dev>
In-Reply-To: <563037@nixpkgs.nixlore.dev>
References: <563037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563037/commits/15869ee60ebf6a71ac0d3c808d4a99a179270b9f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol4/package.nix b/pkgs/by-name/ex/exegol4/package.nix
index 532cd5a4e94f..8419c0bb48cf 100644
--- a/pkgs/by-name/ex/exegol4/package.nix
+++ b/pkgs/by-name/ex/exegol4/package.nix
@@ -18,6 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "argcomplete"
+    "docker"
     "requests"
     "rich"
   ];
