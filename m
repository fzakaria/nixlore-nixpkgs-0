From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ameba-ls: enable __structuredAttrs
Date: Wed, 26 Aug 2026 18:47:53 +0000
Message-ID: <556801.patch.f9e8091e7466@nixpkgs.nixlore.dev>
In-Reply-To: <556801@nixpkgs.nixlore.dev>
References: <556801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556801/commits/f9e8091e74660bb112df2101547830919a32b408
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ameba-ls/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/am/ameba-ls/package.nix b/pkgs/by-name/am/ameba-ls/package.nix
index e4e270f454a3..f42369847086 100644
--- a/pkgs/by-name/am/ameba-ls/package.nix
+++ b/pkgs/by-name/am/ameba-ls/package.nix
@@ -18,6 +18,8 @@ crystal.buildCrystalPackage rec {
   pname = "ameba-ls";
   version = "0.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "crystal-ameba";
     repo = "ameba-ls";
