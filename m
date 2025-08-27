From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] nixos/vlagent: fix typo in command line
Date: Wed, 27 Aug 2025 08:50:16 +0000
Message-ID: <437452.patch.0d0ee9c3e4ed@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/0d0ee9c3e4ed8a98f07a4efbfccb57df5a19fbb2
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2c1a39cefbbc05fe08036802ac33b28a839adea)
---
 nixos/modules/services/monitoring/vlagent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/vlagent.nix b/nixos/modules/services/monitoring/vlagent.nix
index 93aa6b272c71..26023f409868 100644
--- a/nixos/modules/services/monitoring/vlagent.nix
+++ b/nixos/modules/services/monitoring/vlagent.nix
@@ -23,7 +23,7 @@ let
     "-remoteWrite.basicAuth.username=${cfg.remoteWrite.basicAuthUsername}"
   ]
   ++ lib.optionals (cfg.remoteWrite.maxDiskUsagePerUrl != null) [
-    "-remoteWrite.maxDiskUsagePerUrl=${cfg.remoteWrite.maxDiskUsagePerUrl}"
+    "-remoteWrite.maxDiskUsagePerURL=${cfg.remoteWrite.maxDiskUsagePerUrl}"
   ];
 in
 {
