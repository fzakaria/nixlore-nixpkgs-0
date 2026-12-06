From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oqs-provider: add meta.problems.removal
Date: Sun, 06 Dec 2026 19:34:29 +0000
Message-ID: <598426.patch.ffed4d23d6f2@nixpkgs.nixlore.dev>
In-Reply-To: <598426@nixpkgs.nixlore.dev>
References: <598426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598426/commits/ffed4d23d6f225edb799838dafd4821193f1885b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oq/oqs-provider/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
index c6d8a7bfad8f..f6e2992a4951 100644
--- a/pkgs/by-name/oq/oqs-provider/package.nix
+++ b/pkgs/by-name/oq/oqs-provider/package.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ rixxc ];
     platforms = lib.platforms.all;
+    problems.removal.message = "This package has been removed on unstable along with 'openssl_oqs' as mainline openssl 3.5.0+ ships with PQC primitives.";
   };
 })
