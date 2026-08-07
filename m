From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] bonfire: fix typo
Date: Fri, 07 Aug 2026 02:46:01 +0000
Message-ID: <550073.patch.27c76dfbab8c@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/27c76dfbab8c3305cdecc62b992f49697480f71c
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bonfire/package.nix b/pkgs/by-name/bo/bonfire/package.nix
index 59cd225d3f22..e85eeffcccef 100644
--- a/pkgs/by-name/bo/bonfire/package.nix
+++ b/pkgs/by-name/bo/bonfire/package.nix
@@ -60,7 +60,7 @@ in
                 # Explanation: updating all extensions using the same `src` set by `gitUpdater`
                 # to avoid any extension ending up using a `src` no longer matching
                 # the files generated in `pkgs/by-name/bo/bonfire-${extension}/deps{.nix,/}`,
-                # which can happen, and did happened when upstream releases a new version
+                # which can happen, and did happened when upstream released a new version
                 # during the (long) update of a extension,
                 # which is likely since each extension update can easily last one hour.
                 (lib.concatMapStringsSep "\n" (
