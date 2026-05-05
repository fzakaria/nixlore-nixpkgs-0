From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/93] cyrus_sasl: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:10 +0000
Message-ID: <516961.patch.cb14ae8af46b@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/cb14ae8af46b07f6ea42e342da71cefbbb864c93
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyrus_sasl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
index b615a4ecdde3..0faca33ba3b5 100644
--- a/pkgs/by-name/cy/cyrus_sasl/package.nix
+++ b/pkgs/by-name/cy/cyrus_sasl/package.nix
@@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "https://github.com/cyrusimap/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.gz"
-      "http://www.cyrusimap.org/releases/${pname}-${version}.tar.gz"
-      "http://www.cyrusimap.org/releases/old/${pname}-${version}.tar.gz"
+      "https://github.com/cyrusimap/cyrus-sasl/releases/download/cyrus-sasl-${version}/cyrus-sasl-${version}.tar.gz"
+      "http://www.cyrusimap.org/releases/cyrus-sasl-${version}.tar.gz"
+      "http://www.cyrusimap.org/releases/old/cyrus-sasl-${version}.tar.gz"
     ];
     sha256 = "sha256-fM/Gq9Ae1nwaCSSzU+Um8bdmsh9C1FYu5jWo6/xbs4w=";
   };
