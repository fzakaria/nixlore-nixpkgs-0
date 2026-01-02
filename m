From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Fri, 02 Jan 2026 10:40:16 +0000
Message-ID: <476203.patch.6227dce9766f@nixpkgs.nixlore.dev>
In-Reply-To: <476203@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203/commits/6227dce9766f4a4cd818bc864205ba04790ff7f5
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix b/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
index 47db824282ce..c5503a8ef463 100644
--- a/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
+++ b/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     "HAVE_ED25519=1"
     "DESTDIR=$(out)"
     "LOCALBASE="
+    "BINDIR=/libexec/smtpd/"
   ];
 
   meta = {
