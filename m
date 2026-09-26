From: "mtnash" <git@mtna.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/discourse: update config to match v2026.8.0
Date: Sat, 26 Sep 2026 18:21:11 +0000
Message-ID: <567217.patch.cb9bc9228621@nixpkgs.nixlore.dev>
In-Reply-To: <567217@nixpkgs.nixlore.dev>
References: <567217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567217/commits/cb9bc9228621aeaf0c79a879b4685a699d5516cf
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf1b9393620b98d45bd2e1f7e568385ddeacc474)
---
 nixos/modules/services/web-apps/discourse.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index 7ad8705ae658..e5e61b73bac1 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -644,8 +644,8 @@ in
       s3_role_arn = null;
       s3_role_session_name = null;
 
-      max_user_api_reqs_per_minute = 20;
-      max_user_api_reqs_per_day = 2880;
+      max_user_api_reqs_per_minute = 50;
+      max_user_api_reqs_per_day = 4000;
       max_admin_api_reqs_per_minute = 60;
       max_reqs_per_ip_per_minute = 200;
       max_reqs_per_ip_per_10_seconds = 50;
