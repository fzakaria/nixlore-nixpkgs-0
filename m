From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-25.11] opensmtpd-filter-dkimsign: fix libexec path inconsistency"
Date: Tue, 24 Mar 2026 21:34:02 +0000
Message-ID: <503163.patch.e043a221c038@nixpkgs.nixlore.dev>
In-Reply-To: <503163@nixpkgs.nixlore.dev>
References: <503163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503163/commits/e043a221c0384b95e10653d8770112c846e29456
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix b/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
index 8aa6bec164be..63e54618770f 100644
--- a/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
+++ b/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
     "HAVE_ED25519=1"
     "DESTDIR=$(out)"
     "LOCALBASE="
-    "BINDIR=/libexec/smtpd/"
   ];
 
   meta = {
