From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kanidm_1_10: mark as unsupported
Date: Thu, 01 Oct 2026 21:07:12 +0000
Message-ID: <569179.patch.e87f344c7d9e@nixpkgs.nixlore.dev>
In-Reply-To: <569179@nixpkgs.nixlore.dev>
References: <569179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569179/commits/e87f344c7d9eee5f9d70ffdb9a08bc24be289865
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/1_10.nix | 2 +-
 pkgs/top-level/release.nix   | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/kanidm/1_10.nix b/pkgs/servers/kanidm/1_10.nix
index 7601a72038eb..991ca627294a 100644
--- a/pkgs/servers/kanidm/1_10.nix
+++ b/pkgs/servers/kanidm/1_10.nix
@@ -2,5 +2,5 @@ import ./generic.nix {
   version = "1.10.5";
   hash = "sha256-mNdG5iPtnhwvy9PABaRPV6KQfvD+/ZKH2hC6Hfo0y48=";
   cargoHash = "sha256-UE/jZaX/mEJUHBqsk2o0rBcocpoFg5XWAmVk4smm5mc=";
-  eolDate = "2026-08-31";
+  unsupported = true;
 }
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index d1640f95b95a..eae7f1ac1f72 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -48,6 +48,8 @@
         "kanidmWithSecretProvisioning_1_8-1.8.6"
         "kanidm_1_9-1.9.4"
         "kanidmWithSecretProvisioning_1_9-1.9.4"
+        "kanidm_1_10-1.10.5"
+        "kanidmWithSecretProvisioning_1_10-1.10.5"
       ];
     };
 
