From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] heisenbridge: relax deps
Date: Sun, 08 Feb 2026 18:01:40 +0000
Message-ID: <488406.patch.39362b655451@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406/commits/39362b655451aa2cfed8d251582655f05be774ea
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heisenbridge/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/heisenbridge/package.nix b/pkgs/by-name/he/heisenbridge/package.nix
index 625ff384a2c5..e4193a0eaad1 100644
--- a/pkgs/by-name/he/heisenbridge/package.nix
+++ b/pkgs/by-name/he/heisenbridge/package.nix
@@ -27,6 +27,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "irc"
+    "ruamel.yaml"
+    "mautrix"
   ];
 
   dependencies = with python3.pkgs; [
