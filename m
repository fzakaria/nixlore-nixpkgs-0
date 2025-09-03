From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] chromium: fix typo in `update.mjs`
Date: Wed, 03 Sep 2025 22:10:49 +0000
Message-ID: <440001.patch.33bb1b67d717@nixpkgs.nixlore.dev>
In-Reply-To: <440001@nixpkgs.nixlore.dev>
References: <440001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440001/commits/33bb1b67d71717ed7fd28d3a439bb519adc2bf4d
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's committer, not commiter.

Slipped through 9b4cbadf484fbc1af19349ff48cacfee6ff46fb6.

(cherry picked from commit f887ecd3780205dfdfe36fdd0ad7427fe23d9508)
---
 pkgs/applications/networking/browsers/chromium/update.mjs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/update.mjs b/pkgs/applications/networking/browsers/chromium/update.mjs
index 838c07ae6814..9aab0753db78 100755
--- a/pkgs/applications/networking/browsers/chromium/update.mjs
+++ b/pkgs/applications/networking/browsers/chromium/update.mjs
@@ -153,7 +153,7 @@ async function get_gitiles_commit_date(base_url, rev) {
   const response = await (await fetch(url)).text()
   const json = JSON.parse(response.replace(`)]}'\n`, ''))
 
-  const date = new Date(json.commiter.time)
+  const date = new Date(json.committer.time)
   return date.toISOString().split("T")[0]
 }
 
