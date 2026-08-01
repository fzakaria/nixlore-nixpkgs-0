From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gn: enable strictDeps and __structuredAttrs
Date: Sat, 01 Aug 2026 20:46:03 +0000
Message-ID: <548200.patch.e6d03305e955@nixpkgs.nixlore.dev>
In-Reply-To: <548200@nixpkgs.nixlore.dev>
References: <548200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548200/commits/e6d03305e955968d9ccba419cbd654371911d859
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit f048aa98ac4b8aa747f7e4fe3bd87c3e13af4fda)
---
 pkgs/by-name/gn/gn/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 66f02fcc542a..27ad2436fb53 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation {
     '';
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ninja
     python3
