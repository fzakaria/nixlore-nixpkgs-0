From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-cbindgen: enable structuredAttrs
Date: Tue, 13 Oct 2026 22:55:28 +0000
Message-ID: <573815.patch.fcf59da44fb5@nixpkgs.nixlore.dev>
In-Reply-To: <573815@nixpkgs.nixlore.dev>
References: <573815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573815/commits/fcf59da44fb5cb9397c2dca29c3fe66f7f00e69a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-cbindgen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rust-cbindgen/package.nix b/pkgs/by-name/ru/rust-cbindgen/package.nix
index c6e5427f80c2..f4be3fd280e2 100644
--- a/pkgs/by-name/ru/rust-cbindgen/package.nix
+++ b/pkgs/by-name/ru/rust-cbindgen/package.nix
@@ -16,6 +16,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-cbindgen";
   version = "0.29.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cbindgen";
