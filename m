From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expliot: relax cmd2 bound
Date: Wed, 20 May 2026 15:12:24 +0000
Message-ID: <522267.patch.cc5d13dd3a73@nixpkgs.nixlore.dev>
In-Reply-To: <522267@nixpkgs.nixlore.dev>
References: <522267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522267/commits/cc5d13dd3a73beac07a75bb9ca3ad2cf00a94ab9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expliot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/expliot/package.nix b/pkgs/by-name/ex/expliot/package.nix
index a6efef50a9e3..e897c9853502 100644
--- a/pkgs/by-name/ex/expliot/package.nix
+++ b/pkgs/by-name/ex/expliot/package.nix
@@ -21,6 +21,7 @@ buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "cmd2"
     "cryptography"
     "paho-mqtt"
     "pynetdicom"
