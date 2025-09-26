From: "Jaiden Douglas" <contact@ja1den.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] include-what-you-use: add ja1den as maintainer
Date: Fri, 26 Sep 2025 13:42:04 +0000
Message-ID: <446352.patch.8eb3e62473c5@nixpkgs.nixlore.dev>
In-Reply-To: <446352@nixpkgs.nixlore.dev>
References: <446352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446352/commits/8eb3e62473c55efc4dfb3980fd72c61eb3b63378
X-GitHub-Login: ja1den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/include-what-you-use/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/analysis/include-what-you-use/default.nix b/pkgs/development/tools/analysis/include-what-you-use/default.nix
index 2249596d30c9..7ce978428eb1 100644
--- a/pkgs/development/tools/analysis/include-what-you-use/default.nix
+++ b/pkgs/development/tools/analysis/include-what-you-use/default.nix
@@ -63,6 +63,9 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://include-what-you-use.org";
     license = licenses.bsd3;
+    maintainers = [
+      maintainers.ja1den
+    ];
     platforms = platforms.unix;
   };
 }
