From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] unqlite: fix homepage
Date: Sun, 20 Sep 2026 03:08:59 +0000
Message-ID: <565116.patch.0a28dc1c806d@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/0a28dc1c806dd336a9693bd4e50eac6a19aa5735
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unqlite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unqlite/package.nix b/pkgs/by-name/un/unqlite/package.nix
index de260d78c20d..834840a09619 100644
--- a/pkgs/by-name/un/unqlite/package.nix
+++ b/pkgs/by-name/un/unqlite/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   meta = {
-    homepage = "https://unqlite.org/";
+    homepage = "https://github.com/symisc/unqlite";
     description = "Self-contained, serverless, zero-conf, transactional NoSQL DB library";
     longDescription = ''
       UnQLite is a in-process software library which implements a
