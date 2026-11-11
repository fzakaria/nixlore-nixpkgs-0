From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/pleroma: use postgresql_18 in test
Date: Wed, 11 Nov 2026 11:44:29 +0000
Message-ID: <586683.patch.060cb46dc698@nixpkgs.nixlore.dev>
In-Reply-To: <586683@nixpkgs.nixlore.dev>
References: <586683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586683/commits/060cb46dc698890e2c59d4ef018c2592765f87ca
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pleroma.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
index 1a84eb6062c4..b0ecf8b2a842 100644
--- a/nixos/tests/pleroma.nix
+++ b/nixos/tests/pleroma.nix
@@ -226,7 +226,7 @@ import ./make-test-python.nix (
             };
             postgresql = {
               enable = true;
-              package = pkgs.postgresql_14;
+              package = pkgs.postgresql_18;
             };
             nginx = {
               enable = true;
