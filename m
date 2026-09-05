From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libsigcxx_3_0: enable structuredAttrs and strictDeps
Date: Sat, 05 Sep 2026 06:20:48 +0000
Message-ID: <560126.patch.b0c699eea14e@nixpkgs.nixlore.dev>
In-Reply-To: <560126@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126/commits/b0c699eea14eb1197f63f54beb5471da72d5a0ac
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsigcxx/3.0.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libsigcxx/3.0.nix b/pkgs/development/libraries/libsigcxx/3.0.nix
index 5f8d78897419..5a1c82cfe251 100644
--- a/pkgs/development/libraries/libsigcxx/3.0.nix
+++ b/pkgs/development/libraries/libsigcxx/3.0.nix
@@ -12,6 +12,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libsigc++";
   version = "3.8.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "libsigcplusplus";
     repo = "libsigcplusplus";
