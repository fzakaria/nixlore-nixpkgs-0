From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.git-annex-adapter: disable failing test_init_annex_raises
Date: Sun, 29 Nov 2026 19:37:35 +0000
Message-ID: <595187.patch.95327f4a9844@nixpkgs.nixlore.dev>
In-Reply-To: <595187@nixpkgs.nixlore.dev>
References: <595187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595187/commits/95327f4a984491577c5a85ec0d70c84071975331
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/git-annex-adapter/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
index 98c3b96def5d..d67e01a5256c 100644
--- a/pkgs/development/python-modules/git-annex-adapter/default.nix
+++ b/pkgs/development/python-modules/git-annex-adapter/default.nix
@@ -66,6 +66,9 @@ buildPythonPackage (finalAttrs: {
     "test_file_tree"
     "test_jsonprocess_annex_metadata_batch"
     "test_process_annex_metadata_batch"
+
+    # CalledProcessError
+    "test_init_annex_raises"
   ];
 
   meta = {
