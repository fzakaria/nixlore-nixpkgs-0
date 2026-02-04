From: "Brian Melton-Grace" <b.meltongrace@ngrok.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update update.sh to use new ngrok.com check URL
Date: Wed, 04 Feb 2026 00:21:03 +0000
Message-ID: <486767.patch.1da9a0842cfb@nixpkgs.nixlore.dev>
In-Reply-To: <486767@nixpkgs.nixlore.dev>
References: <486767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486767/commits/1da9a0842cfb93f70c3b3ea72f862aaa490db5c6
X-GitHub-Login: iambmelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/ngrok/update.sh b/pkgs/by-name/ng/ngrok/update.sh
index 60649faf05cb..c1042114ba2b 100755
--- a/pkgs/by-name/ng/ngrok/update.sh
+++ b/pkgs/by-name/ng/ngrok/update.sh
@@ -7,7 +7,7 @@ cd "$(dirname "${BASH_SOURCE[0]}")"
 
 get_download_info() {
     xh --json \
-        https://update.equinox.io/check \
+        https://update.ngrok-agent.com/check \
         'Accept:application/json; q=1; version=1; charset=utf-8' \
         'Content-Type:application/json; charset=utf-8' \
         app_id=app_c3U4eZcDbjV \
