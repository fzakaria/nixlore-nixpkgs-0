From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.pleroma: migrate to postgresql_14, as 13 is EOL
Date: Mon, 17 Nov 2025 10:54:07 +0000
Message-ID: <462543.patch.7212861f8556@nixpkgs.nixlore.dev>
In-Reply-To: <462543@nixpkgs.nixlore.dev>
References: <462543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462543/commits/7212861f85562df2c2830fa2658dd1196ad50db1
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pleroma.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
index 793a034b3c66..1a84eb6062c4 100644
--- a/nixos/tests/pleroma.nix
+++ b/nixos/tests/pleroma.nix
@@ -226,7 +226,7 @@ import ./make-test-python.nix (
             };
             postgresql = {
               enable = true;
-              package = pkgs.postgresql_13;
+              package = pkgs.postgresql_14;
             };
             nginx = {
               enable = true;
