From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add lukas-sgx
Date: Wed, 10 Jun 2026 23:24:30 +0000
Message-ID: <530545.patch.05218438d4a3@nixpkgs.nixlore.dev>
In-Reply-To: <530545@nixpkgs.nixlore.dev>
References: <530545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530545/commits/05218438d4a333abd39b888b59596ebfa4cbd34a
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 pkgs/by-name/hs/hss/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c7ea2f7c7263..f71b35acc928 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16298,6 +16298,12 @@
     githubId = 30468956;
     name = "Lukas Heiligenbrunner";
   };
+  lukas-sgx = {
+    email = "lukas.soigneux@epitech.eu";
+    github = "lukas-sgx";
+    githubId = 68616614;
+    name = "Lukas Soigneux";
+  };
   lukaslihotzki = {
     email = "lukas@lihotzki.de";
     github = "lukaslihotzki";
diff --git a/pkgs/by-name/hs/hss/package.nix b/pkgs/by-name/hs/hss/package.nix
index 8fd462d86830..3afed755415a 100644
--- a/pkgs/by-name/hs/hss/package.nix
+++ b/pkgs/by-name/hs/hss/package.nix
@@ -33,7 +33,10 @@ buildRubyGem rec {
     '';
     homepage = "https://github.com/akerl/hss";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nixy ];
+    maintainers = with lib.maintainers; [
+      nixy
+      lukas-sgx
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "hss";
   };
