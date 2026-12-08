From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles-unwrapped: 67.7 -> 67.11
Date: Tue, 08 Dec 2026 17:52:46 +0000
Message-ID: <599507.patch.5fb0eb749244@nixpkgs.nixlore.dev>
In-Reply-To: <599507@nixpkgs.nixlore.dev>
References: <599507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599507/commits/5fb0eb749244e0559a045ade972c6bf063cd631e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 622277f8e900..c8a200909a1d 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -39,13 +39,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "67.7";
+  version = "67.11";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-jSN+Nr22hykkOi1jXJjwQ5oNO9xHWUkc4RWB5rlsNmw=";
+    hash = "sha256-OQNOKrBl1oWiHJ0ZX9cMrRLCQpW6Qju3JMMTisvM5kc=";
   };
 
   patches = [
