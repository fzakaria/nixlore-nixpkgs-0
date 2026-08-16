From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/printing: migrate to remove PCRE usage
Date: Sun, 16 Aug 2026 09:44:10 +0000
Message-ID: <553268.patch.74c42c53fc19@nixpkgs.nixlore.dev>
In-Reply-To: <553268@nixpkgs.nixlore.dev>
References: <553268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553268/commits/74c42c53fc19df102844c61bcbfa52b73da42c91
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/printing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index 2cf12cfa807b..8e79e0aa9511 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -103,7 +103,7 @@ in
         "${pkgs.groff.doc}/share/doc/*/examples/mom/penguin.pdf",
         "${pkgs.groff.doc}/share/doc/*/meref.ps",
         "${pkgs.cups.out}/share/doc/cups/images/cups.png",
-        "${pkgs.pcre.doc}/share/doc/pcre/pcre.txt",
+        "${pkgs.groff.doc}/share/doc/*/examples/mom/README.txt",
     ]:
         file_name = os.path.basename(file)
         with subtest(f"print {file_name}"):
