From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmime: unstable-2022-03-26 -> 0-unstable-2025-07-21
Date: Mon, 20 Oct 2025 11:55:25 +0000
Message-ID: <453837.patch.a73482b1dfa8@nixpkgs.nixlore.dev>
In-Reply-To: <453837@nixpkgs.nixlore.dev>
References: <453837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453837/commits/a73482b1dfa89982a3fb69e6b31673d563ded373
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vm/vmime/package.nix b/pkgs/by-name/vm/vmime/package.nix
index 7b82f03b1cfe..238e8bc41ee9 100644
--- a/pkgs/by-name/vm/vmime/package.nix
+++ b/pkgs/by-name/vm/vmime/package.nix
@@ -18,12 +18,12 @@ stdenv.mkDerivation {
   pname = "vmime";
   # XXX: using unstable rev for now to comply with the removal of
   # deprecated symbols in the latest release of gsasl
-  version = "unstable-2022-03-26";
+  version = "0-unstable-2025-07-21";
   src = fetchFromGitHub {
     owner = "kisli";
     repo = "vmime";
-    rev = "fc69321d5304c73be685c890f3b30528aadcfeaf";
-    sha256 = "sha256-DUcGQcT7hp5Rs2Z5C8wo+3BYwWqED0KrF3h3vgLiiow=";
+    rev = "7046a4360bbeea21d1d8b5cfa4589bb4df7f980d";
+    sha256 = "sha256-cwilSnybH5E0wq384lPnqAjPkQTLtlWS8NhmoFE/13k=";
   };
 
   buildInputs = [
