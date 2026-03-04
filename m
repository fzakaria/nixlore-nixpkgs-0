From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seagoat: relax outdated dependency on stop-words
Date: Wed, 04 Mar 2026 18:13:06 +0000
Message-ID: <496628.patch.f1530e6853c2@nixpkgs.nixlore.dev>
In-Reply-To: <496628@nixpkgs.nixlore.dev>
References: <496628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496628/commits/f1530e6853c2de47582cb08984eb0e190f259c37
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seagoat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
index 6aa23163268b..00c7a49288a2 100644
--- a/pkgs/by-name/se/seagoat/package.nix
+++ b/pkgs/by-name/se/seagoat/package.nix
@@ -30,6 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "chromadb"
     "psutil"
     "setuptools"
+    "stop-words"
     "ollama"
   ];
 
