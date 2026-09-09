From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipopt: enable __structuredAttrs and strictDeps
Date: Wed, 09 Sep 2026 10:02:30 +0000
Message-ID: <561549.patch.f9c808b2fd2e@nixpkgs.nixlore.dev>
In-Reply-To: <561549@nixpkgs.nixlore.dev>
References: <561549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561549/commits/f9c808b2fd2e110817eef96f7f87a1a173087f4b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipopt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
index c0182f411100..b0753c0d9f46 100644
--- a/pkgs/by-name/ip/ipopt/package.nix
+++ b/pkgs/by-name/ip/ipopt/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ipopt";
   version = "3.14.19";
 
+  __structuredAttrs = true;
+  srictDeps = true;
+
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Ipopt";
