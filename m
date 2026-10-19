From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] boxfort: set __structuredAttrs, strictDeps
Date: Mon, 19 Oct 2026 12:36:23 +0000
Message-ID: <575983.patch.1f82aacb3a31@nixpkgs.nixlore.dev>
In-Reply-To: <575983@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983/commits/1f82aacb3a31127549287c89a571227377cdc053
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfort/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index dafadc590811..530ab67e736b 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "boxfort";
   version = "0.1.8";
 
+  __structuredAttrs = true;
+  __strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Snaipe";
     repo = "BoxFort";
