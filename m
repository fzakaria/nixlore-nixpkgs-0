From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: add GHSA-rqvm-hhh5-vrx7 to knownVulneraribilites
Date: Thu, 19 Nov 2026 10:50:20 +0000
Message-ID: <590346.patch.a64c6238ee6c@nixpkgs.nixlore.dev>
In-Reply-To: <590346@nixpkgs.nixlore.dev>
References: <590346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590346/commits/a64c6238ee6c58c40bbb6684adfaa377f4f20547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index e5ac3a58ab4c..f7e8075a7c22 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -270,5 +270,8 @@ stdenv.mkDerivation (finalAttrs: {
       helsinki-Jo
       mindavi
     ];
+    knownVulnerabilities = [
+      "GHSA-rqvm-hhh5-vrx7"
+    ];
   };
 })
