From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: add CVE-2026-14738 to meta.knownVulnerabilities
Date: Sun, 16 Aug 2026 10:51:47 +0000
Message-ID: <553283.patch.74a46296de75@nixpkgs.nixlore.dev>
In-Reply-To: <553283@nixpkgs.nixlore.dev>
References: <553283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553283/commits/74a46296de75a212f087ccf01d306a06033d9029
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da18f5a1e3e282acf248ed872192db69d58fd259)
---
 pkgs/by-name/ex/exo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index d8acacd3973a..ddfbd103e0df 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -225,5 +225,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "exo";
+    knownVulnerabilities = [
+      # https://github.com/NixOS/nixpkgs/issues/538886
+      "CVE-2026-14738"
+    ];
   };
 })
