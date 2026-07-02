From: "Burfeind, Jan-Niklas" <jan-niklas.burfeind@sennheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] enscript: Modernize package
Date: Thu, 02 Jul 2026 14:05:37 +0000
Message-ID: <537815.patch.8a8831a1bfc9@nixpkgs.nixlore.dev>
In-Reply-To: <537815@nixpkgs.nixlore.dev>
References: <537815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537815/commits/8a8831a1bfc9f1f8d7605e2043f44b98e37c40fa
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enscript/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/en/enscript/package.nix b/pkgs/by-name/en/enscript/package.nix
index 2ef594bf8e3f..8ff18c3e8f07 100644
--- a/pkgs/by-name/en/enscript/package.nix
+++ b/pkgs/by-name/en/enscript/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description = "Converter from ASCII to PostScript, HTML, or RTF";
 
