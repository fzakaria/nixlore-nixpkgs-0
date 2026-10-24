From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kopf: fix src hash
Date: Sat, 24 Oct 2026 21:32:06 +0000
Message-ID: <578509.patch.e9d3f66a7423@nixpkgs.nixlore.dev>
In-Reply-To: <578509@nixpkgs.nixlore.dev>
References: <578509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578509/commits/e9d3f66a7423973baef4b1a7a920a785725be6bd
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1.45.1 bump in #574365 kept the 1.44.6 source hash, so the old
source was silently reused.

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/kopf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
index 270e2b001c10..3d71bd40a038 100644
--- a/pkgs/development/python-modules/kopf/default.nix
+++ b/pkgs/development/python-modules/kopf/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "nolar";
     repo = "kopf";
     tag = finalAttrs.version;
-    hash = "sha256-ffBdauplO1WkrXcsJuCKBhlkXpoinFqRU24uSoDQIm0=";
+    hash = "sha256-TwNkfUHaBM7gfRHZlAXBj+Iundr6Bmf6X6CFxQZuN5E=";
   };
 
   build-system = [
