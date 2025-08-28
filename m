From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.python-codon-tables: add changelog to meta
Date: Thu, 28 Aug 2025 10:31:16 +0000
Message-ID: <437875.patch.9c293c0bc075@nixpkgs.nixlore.dev>
In-Reply-To: <437875@nixpkgs.nixlore.dev>
References: <437875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437875/commits/9c293c0bc0750aef8b2cecfa1c5ec4bde14ef3f3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-codon-tables/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-codon-tables/default.nix b/pkgs/development/python-modules/python-codon-tables/default.nix
index 50a2c3b8aec6..e1ba3a0b8f5e 100644
--- a/pkgs/development/python-modules/python-codon-tables/default.nix
+++ b/pkgs/development/python-modules/python-codon-tables/default.nix
@@ -26,6 +26,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/Edinburgh-Genome-Foundry/codon-usage-tables";
     description = "Codon Usage Tables for Python, from kazusa.or.jp";
+    changelog = "https://github.com/Edinburgh-Genome-Foundry/python_codon_tables/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ prusnak ];
   };
