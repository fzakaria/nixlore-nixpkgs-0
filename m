From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] rust-audit-info: use finalAttrs
Date: Thu, 05 Mar 2026 17:55:34 +0000
Message-ID: <496952.patch.3352ddfee37a@nixpkgs.nixlore.dev>
In-Reply-To: <496952@nixpkgs.nixlore.dev>
References: <496952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496952/commits/3352ddfee37a9d8290c36589c6bbd0a59fc6d463
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-audit-info/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-audit-info/package.nix b/pkgs/by-name/ru/rust-audit-info/package.nix
index 63a4b98019cc..43664343aa78 100644
--- a/pkgs/by-name/ru/rust-audit-info/package.nix
+++ b/pkgs/by-name/ru/rust-audit-info/package.nix
@@ -9,7 +9,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.5.4";
 
   src = fetchCrate {
-    inherit (finalAttrs) pname version;
+    pname = "rust-audit-info";
+    inherit (finalAttrs) version;
     hash = "sha256-zxdF65/9cgdDLM7HA30NCEZj1S5SogH+oM3aq55K0os=";
   };
 
