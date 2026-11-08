From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] versitygw: skip tests requiring extended attributes
Date: Sun, 08 Nov 2026 20:53:14 +0000
Message-ID: <585102.patch.4d4f261c22f4@nixpkgs.nixlore.dev>
In-Reply-To: <585102@nixpkgs.nixlore.dev>
References: <585102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585102/commits/4d4f261c22f49d51e72cbfe21ac50197b471d86f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.16.0
---
 pkgs/by-name/ve/versitygw/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index dfa6bab86465..8f3726d80e48 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -56,6 +56,15 @@ buildGoModule (finalAttrs: {
         "^TestExcludeDirsCaseAgrees$"
         "^TestExcludedDirKeysReserved$"
         "^TestExcludeDirsEmptyKeysAllowed$"
+        "^TestGetObjectRemovedBeforeOpen$"
+        "^TestGetObjectPreReadOrder$"
+        "^TestGetObjectPreReadVersion$"
+        "^TestGetObjectPreReadDirObject$"
+        "^TestListBucketsVisibilityBackendCalls$"
+        "^TestListObjectsSkipsEntryWhoseDirIsGone$"
+        "^TestFileToObjSkipsEntryWhoseInfoIsGone$"
+        "^TestLiveObjVersionIdObjectRemoved$"
+        "^TestHeadObjectDeleteMarker$"
         "/xattr$"
       ];
     in
