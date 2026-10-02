From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kanidm_1_10: mark as unsupported
Date: Fri, 02 Oct 2026 12:40:38 +0000
Message-ID: <569432.patch.497d4b27cf64@nixpkgs.nixlore.dev>
In-Reply-To: <569432@nixpkgs.nixlore.dev>
References: <569432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569432/commits/497d4b27cf64bf67a8ad70e0ed483cb8e9bb6b41
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e87f344c7d9eee5f9d70ffdb9a08bc24be289865)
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
index e0e4c710fdcd..33b95a7cd3c8 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -49,6 +49,8 @@
         "kanidmWithSecretProvisioning_1_8-1.8.6"
         "kanidm_1_9-1.9.4"
         "kanidmWithSecretProvisioning_1_9-1.9.4"
+        "kanidm_1_10-1.10.5"
+        "kanidmWithSecretProvisioning_1_10-1.10.5"
       ];
     };
 
