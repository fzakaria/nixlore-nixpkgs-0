From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] otterwiki: set __structuredAttrs = true
Date: Fri, 05 Sep 2025 20:17:33 +0000
Message-ID: <440513.patch.830c7ed0dceb@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513/commits/830c7ed0dcebd984a9c5eea60f39789ce244e052
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otterwiki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
index 73e51a446aa7..d94c436b3d19 100644
--- a/pkgs/by-name/ot/otterwiki/package.nix
+++ b/pkgs/by-name/ot/otterwiki/package.nix
@@ -13,6 +13,7 @@ in
 python.pkgs.buildPythonApplication rec {
   pname = "otterwiki";
   version = "2.20.5";
+  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchFromGitHub {
