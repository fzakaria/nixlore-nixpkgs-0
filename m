From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:58:30 +0000
Message-ID: <598081.patch.f3e20e05db50@nixpkgs.nixlore.dev>
In-Reply-To: <598081@nixpkgs.nixlore.dev>
References: <598081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598081/commits/f3e20e05db500876b48b181d98c86bb324344565
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index b50da6f5ca99..13b438d4b5f0 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -405,6 +405,8 @@ stdenv.mkDerivation (finalAttrs: {
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "fishshell" finalAttrs.version;
   };
 
+  __structuredAttrs = true;
+
   passthru = {
     shellPath = "/bin/fish";
     tests = {
