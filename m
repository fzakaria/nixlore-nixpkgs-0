From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.earlyoom: remove ncfavier as maintainer
Date: Mon, 02 Feb 2026 23:42:57 +0000
Message-ID: <486423.patch.e9c977993405@nixpkgs.nixlore.dev>
In-Reply-To: <486423@nixpkgs.nixlore.dev>
References: <486423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486423/commits/e9c977993405ff616af0256b2495f19197753e26
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/earlyoom.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/earlyoom.nix b/nixos/tests/earlyoom.nix
index 35415bed87a3..efe2b52942e4 100644
--- a/nixos/tests/earlyoom.nix
+++ b/nixos/tests/earlyoom.nix
@@ -2,7 +2,6 @@
 {
   name = "earlyoom";
   meta.maintainers = with lib.maintainers; [
-    ncfavier
     oxalica
   ];
 
