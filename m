From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyro-ppl: add Filippo-Galli to maintainers
Date: Mon, 05 Oct 2026 10:50:09 +0000
Message-ID: <570459.patch.c10e3fba62dc@nixpkgs.nixlore.dev>
In-Reply-To: <570459@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459/commits/c10e3fba62dcb1f9ced10b63eed7a787e5c1960c
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyro-ppl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
index 1e008665fd3a..3d9b6b93cf1a 100644
--- a/pkgs/development/python-modules/pyro-ppl/default.nix
+++ b/pkgs/development/python-modules/pyro-ppl/default.nix
@@ -74,8 +74,9 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      teh
+      Filippo-Galli
       georgewhewell
+      teh
     ];
   };
 })
