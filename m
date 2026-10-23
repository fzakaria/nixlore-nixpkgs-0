From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] valgrind: enable structuredAttrs
Date: Fri, 23 Oct 2026 12:01:34 +0000
Message-ID: <577819.patch.0d62625c7f57@nixpkgs.nixlore.dev>
In-Reply-To: <577819@nixpkgs.nixlore.dev>
References: <577819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577819/commits/0d62625c7f57875786ac8303a675b71a3b320413
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index c0e6f19ce826..4293cfd90a51 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -108,6 +108,8 @@ stdenv.mkDerivation rec {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://valgrind.org/";
     description = "Debugging and profiling tool suite";
