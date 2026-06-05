From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mandoc: add `man` output
Date: Fri, 05 Jun 2026 03:45:08 +0000
Message-ID: <528207.patch.42a984cc18a1@nixpkgs.nixlore.dev>
In-Reply-To: <528207@nixpkgs.nixlore.dev>
References: <528207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528207/commits/42a984cc18a110a688fd06cfebf72442dea51150
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mandoc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/mandoc/package.nix b/pkgs/by-name/ma/mandoc/package.nix
index 22d603e8ef20..50c2c6e3fbeb 100644
--- a/pkgs/by-name/ma/mandoc/package.nix
+++ b/pkgs/by-name/ma/mandoc/package.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "8bf0d570f01e70a6e124884088870cbed7537f36328d512909eb10cd53179d9c";
   };
 
+outputs =[
+  "out"
+  "man"
+];
+
   buildInputs = [ zlib ];
 
   configureLocal = ''
