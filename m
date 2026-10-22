From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gscan2pdf: enable structuredAttrs
Date: Thu, 22 Oct 2026 10:01:53 +0000
Message-ID: <577266.patch.83cec72eb79e@nixpkgs.nixlore.dev>
In-Reply-To: <577266@nixpkgs.nixlore.dev>
References: <577266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577266/commits/83cec72eb79e17fbec9e266bc8c66f4abe4e4454
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gscan2pdf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gs/gscan2pdf/package.nix b/pkgs/by-name/gs/gscan2pdf/package.nix
index fbad41a82cf3..ec4be0cdf9f1 100644
--- a/pkgs/by-name/gs/gscan2pdf/package.nix
+++ b/pkgs/by-name/gs/gscan2pdf/package.nix
@@ -145,6 +145,8 @@ perlPackages.buildPerlPackage rec {
       make test
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "GUI to produce PDFs or DjVus from scanned documents";
     homepage = "https://gscan2pdf.sourceforge.net/";
