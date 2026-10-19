From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] criterion: set __structuredAttrs, strictDeps
Date: Mon, 19 Oct 2026 12:36:26 +0000
Message-ID: <575983.patch.e855122c755f@nixpkgs.nixlore.dev>
In-Reply-To: <575983@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983/commits/e855122c755f90177a252f5c1590e72da87c6d39
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criterion/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
index ed417829b312..8041ba5fc464 100644
--- a/pkgs/by-name/cr/criterion/package.nix
+++ b/pkgs/by-name/cr/criterion/package.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "criterion";
   version = "2.5.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Snaipe";
     repo = "Criterion";
