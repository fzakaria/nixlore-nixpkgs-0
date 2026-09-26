From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typesense: 29.0 -> 29.1
Date: Sat, 26 Sep 2026 04:41:13 +0000
Message-ID: <567055.patch.a4066d4c7670@nixpkgs.nixlore.dev>
In-Reply-To: <567055@nixpkgs.nixlore.dev>
References: <567055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567055/commits/a4066d4c767049218b0813c2eb742bf1c17dc2b9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes https://github.com/NixOS/nixpkgs/issues/531281

Changelog: https://github.com/typesense/typesense/releases/tag/v29.1
Diff: https://github.com/typesense/typesense/compare/v29.0...v29.1
Not-cherry-picked-because: 29.1 is not available in unstable
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ty/typesense/sources.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ty/typesense/sources.json b/pkgs/by-name/ty/typesense/sources.json
index 31bbf29f9a95..2d0c17daa767 100644
--- a/pkgs/by-name/ty/typesense/sources.json
+++ b/pkgs/by-name/ty/typesense/sources.json
@@ -1,21 +1,21 @@
 {
-  "version": "29.0",
+  "version": "29.1",
   "platforms": {
     "aarch64-linux": {
       "arch": "linux-arm64",
-      "hash": "sha256-ztjCyK2378tg9yT9D6ProINlMT5GyUIEH8duHivCQ2E="
+      "hash": "sha256-A5HmrKZ4WQ6wh5uLBcns2bsYyKIF8eAdZi6v29XUgXU="
     },
     "x86_64-linux": {
       "arch": "linux-amd64",
-      "hash": "sha256-BD0qE1dEVKVUPwO2fMO0SMXiwG9dD0RMnAzkVZitFKA="
+      "hash": "sha256-Jq5I78pNNJKYFtk+rBbOt/JqA0I+MMLV75FspqvF8RU="
     },
     "x86_64-darwin": {
       "arch": "darwin-amd64",
-      "hash": "sha256-9imHOPW8OkFczuNxXGn3bXFI49BIdUJ5GGh1mrvcMgE="
+      "hash": "sha256-hSSPkPcqwqdb/V9vRvTLYwSzAdk0e94hVgCpQUNZcfo="
     },
     "aarch64-darwin": {
       "arch": "darwin-arm64",
-      "hash": "sha256-yAOR/bGYBQGp8Mllhh0yKyqmItd2+IfLib3W+lIHwr0="
+      "hash": "sha256-BH6h27FU9rrGqRPgN22kfOf3a1yQ4InNVY+ms0WXkpk="
     }
   }
 }
