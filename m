From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i2pd-tools: add ryand56 as maintainer
Date: Sun, 10 May 2026 11:55:54 +0000
Message-ID: <518668.patch.cc022de1a213@nixpkgs.nixlore.dev>
In-Reply-To: <518668@nixpkgs.nixlore.dev>
References: <518668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518668/commits/cc022de1a213b9ac4e5a59abbb24ac6a68b1379b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i2/i2pd-tools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i2/i2pd-tools/package.nix b/pkgs/by-name/i2/i2pd-tools/package.nix
index 62715e96452e..a4cf1c55f1d3 100644
--- a/pkgs/by-name/i2/i2pd-tools/package.nix
+++ b/pkgs/by-name/i2/i2pd-tools/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation {
     description = "Toolsuite to work with keys and eepsites";
     homepage = "https://github.com/PurpleI2P/i2pd-tools";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ MulliganSecurity ];
+    maintainers = with lib.maintainers; [
+      MulliganSecurity
+      ryand56
+    ];
     platforms = lib.platforms.linux;
   };
 }
