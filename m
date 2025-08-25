From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.toList: fix typo in docs
Date: Mon, 25 Aug 2025 18:17:48 +0000
Message-ID: <436837.patch.e17a4719a967@nixpkgs.nixlore.dev>
In-Reply-To: <436837@nixpkgs.nixlore.dev>
References: <436837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436837/commits/e17a4719a967e856428eab1537cf511152f5e59a
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 226e264176a0..3d324e545dd4 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -829,7 +829,7 @@ rec {
     toList [ 1 2 ]
     => [ 1 2 ]
     toList "hi"
-    => [ "hi "]
+    => [ "hi" ]
     ```
 
     :::
