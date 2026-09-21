From: "Evelyn Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modules/system76-scheduler: fix typo
Date: Mon, 21 Sep 2026 15:16:00 +0000
Message-ID: <565581.patch.9a11516b6a4b@nixpkgs.nixlore.dev>
In-Reply-To: <565581@nixpkgs.nixlore.dev>
References: <565581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565581/commits/9a11516b6a4b27e17de5965689b1cc09dfee98e5
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/system76-scheduler.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 1614c2de4c4b..cb02acf1ed9d 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -200,7 +200,7 @@ in
           useExecsnoop = mkOption {
             type = bool;
             default = true;
-            description = "Use execsnoop (otherwise poll the precess list periodically).";
+            description = "Use execsnoop (otherwise poll the process list periodically).";
           };
 
           refreshInterval = mkOption {
