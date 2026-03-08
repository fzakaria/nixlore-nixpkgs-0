From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Sun, 08 Mar 2026 03:56:41 +0000
Message-ID: <497807.patch.51da621d2bc0@nixpkgs.nixlore.dev>
In-Reply-To: <497807@nixpkgs.nixlore.dev>
References: <497807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497807/commits/51da621d2bc0568ef358bb50c73996f4ddb86c87
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6227dce9766f4a4cd818bc864205ba04790ff7f5)
---
 pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix b/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
index 63e54618770f..8aa6bec164be 100644
--- a/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
+++ b/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     "HAVE_ED25519=1"
     "DESTDIR=$(out)"
     "LOCALBASE="
+    "BINDIR=/libexec/smtpd/"
   ];
 
   meta = {
