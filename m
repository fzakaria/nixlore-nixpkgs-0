From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.exegol: relax Pydantic dependency
Date: Wed, 15 Jul 2026 00:24:40 +0000
Message-ID: <542007.patch.f4a1600ddc02@nixpkgs.nixlore.dev>
In-Reply-To: <542007@nixpkgs.nixlore.dev>
References: <542007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542007/commits/f4a1600ddc0261c166c4cfb7ed6cfe230a38765a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 4a315fd84622..43ac070e546e 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "argcomplete"
     "cryptography"
+    "pydantic"
     "requests"
     "rich"
     "supabase"
