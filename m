From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] unqlite: fix homepage
Date: Sat, 26 Sep 2026 10:25:01 +0000
Message-ID: <567137.patch.f264fc746b7c@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/f264fc746b7c8c935344fe3e7474b244e5f204b4
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unqlite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unqlite/package.nix b/pkgs/by-name/un/unqlite/package.nix
index de260d78c20d..5c9a8258ff25 100644
--- a/pkgs/by-name/un/unqlite/package.nix
+++ b/pkgs/by-name/un/unqlite/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   meta = {
-    homepage = "https://unqlite.org/";
+    homepage = "https://unqlite.symisc.net/";
     description = "Self-contained, serverless, zero-conf, transactional NoSQL DB library";
     longDescription = ''
       UnQLite is a in-process software library which implements a
