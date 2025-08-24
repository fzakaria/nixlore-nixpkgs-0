From: "Plume" <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update lib/attrsets.nix
Date: Sun, 24 Aug 2025 10:35:35 +0000
Message-ID: <436434.patch.36f36bfcb6a7@nixpkgs.nixlore.dev>
In-Reply-To: <436434@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434/commits/36f36bfcb6a753c2d0d1ac1381662edfdbcb2edf
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Johannes Kirschbauer <hsjobeki+github@gmail.com>
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index f35d31be690a..ccc68f1f8996 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1230,7 +1230,7 @@ rec {
 
     `f`
 
-    : A function, given the a string s from the list xs, returns a new `nameValuePair`.
+    : A function, given a string `s` from the list `xs`, returns a new `nameValuePair`.
 
     # Type
 
