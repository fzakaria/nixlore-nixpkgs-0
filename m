From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: fix missing zed-functions.sh
Date: Mon, 19 Jan 2026 20:40:14 +0000
Message-ID: <481750.patch.c91db261754c@nixpkgs.nixlore.dev>
In-Reply-To: <481750@nixpkgs.nixlore.dev>
References: <481750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481750/commits/c91db261754cd5c1e127dc50c2110987e0d1ee52
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index a479b7242f56..60db7399cdda 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -855,6 +855,7 @@ in
               "resilver_finish-start-scrub.sh"
               "scrub_finish-notify.sh"
               "statechange-notify.sh"
+              "zed-functions.sh"
             ]
             ++ lib.optionals (lib.versionOlder cfgZfs.package.version "2.4") [
               "deadman-slot_off.sh"
