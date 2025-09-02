From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium: fix typo in `update.mjs`
Date: Tue, 02 Sep 2025 21:55:45 +0000
Message-ID: <439726.patch.f887ecd37802@nixpkgs.nixlore.dev>
In-Reply-To: <439726@nixpkgs.nixlore.dev>
References: <439726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439726/commits/f887ecd3780205dfdfe36fdd0ad7427fe23d9508
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's committer, not commiter.

Slipped through 9b4cbadf484fbc1af19349ff48cacfee6ff46fb6.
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
 
