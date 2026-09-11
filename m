From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] autopen: use OpenSSL 4.1.x
Date: Fri, 11 Sep 2026 12:36:25 +0000
Message-ID: <562276.patch.809312c5b6ed@nixpkgs.nixlore.dev>
In-Reply-To: <562276@nixpkgs.nixlore.dev>
References: <562276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562276/commits/809312c5b6ed625705e96a9b96a89d055d041cba
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopen/tests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autopen/tests/default.nix b/pkgs/by-name/au/autopen/tests/default.nix
index fc832aad283d..b35e58009743 100644
--- a/pkgs/by-name/au/autopen/tests/default.nix
+++ b/pkgs/by-name/au/autopen/tests/default.nix
@@ -6,7 +6,7 @@
   testSignedPackages,
   linkFarm,
   runCommand,
-  openssl_4_0,
+  openssl_4_1,
 }:
 
 {
@@ -58,7 +58,7 @@ linkFarm "autopen-test" (
           nativeBuildInputs = [
             # Versions prior to 4.0 suffer from
             # <https://github.com/openssl/openssl/issues/15124>…
-            openssl_4_0
+            openssl_4_1
           ];
           inherit (signedPackages) uefiCertificate;
           strictDeps = true;
