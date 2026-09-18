From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/52] ironcalc: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:28 +0000
Message-ID: <564645.patch.6671fc2c8d47@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/6671fc2c8d4724ab18b34b391bb522d2622c211e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironcalc/python.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ir/ironcalc/python.nix b/pkgs/by-name/ir/ironcalc/python.nix
index 8ef3e505032f..1b96d2cd7c64 100644
--- a/pkgs/by-name/ir/ironcalc/python.nix
+++ b/pkgs/by-name/ir/ironcalc/python.nix
@@ -19,7 +19,6 @@ buildPythonPackage {
     cd bindings/python
   '';
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   cargoDeps = rustPlatform.fetchCargoVendor {
