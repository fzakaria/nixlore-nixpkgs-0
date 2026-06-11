From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.roadtools: add mainProgram
Date: Thu, 11 Jun 2026 14:21:43 +0000
Message-ID: <530745.patch.a87194841819@nixpkgs.nixlore.dev>
In-Reply-To: <530745@nixpkgs.nixlore.dev>
References: <530745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530745/commits/a87194841819eeeb2346f4c9fce6631b2ecc2414
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roadtools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/roadtools/default.nix b/pkgs/development/python-modules/roadtools/default.nix
index a1ae3ac156d9..30e137620f87 100644
--- a/pkgs/development/python-modules/roadtools/default.nix
+++ b/pkgs/development/python-modules/roadtools/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/dirkjanm/ROADtools";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "roadtools";
   };
 })
