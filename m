From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] rusthound-ce: update changelog entry
Date: Mon, 12 Jan 2026 14:28:31 +0000
Message-ID: <479367.patch.ca81eef100a0@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/ca81eef100a0e6272e8a0b7bccca2a20419a8b15
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusthound-ce/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rusthound-ce/package.nix b/pkgs/by-name/ru/rusthound-ce/package.nix
index b90c3feca21e..840e58b5792b 100644
--- a/pkgs/by-name/ru/rusthound-ce/package.nix
+++ b/pkgs/by-name/ru/rusthound-ce/package.nix
@@ -7,6 +7,7 @@
   rustPlatform,
   versionCheckHook,
 }:
+
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusthound-ce";
   version = "2.4.7";
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Active Directory data ingestor for BloodHound Community Edition written in Rust";
     homepage = "https://github.com/g0h4n/RustHound-CE";
-    changelog = "https://github.com/g0h4n/RustHound-CE/blob/main/CHANGELOG.md";
+    changelog = "https://github.com/g0h4n/RustHound-CE/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.eleonora ];
     mainProgram = "rusthound-ce";
