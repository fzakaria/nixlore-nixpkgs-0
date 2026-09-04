From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llama-index-readers-docling: 0.4.2 -> 0.5.0
Date: Fri, 04 Sep 2026 08:46:29 +0000
Message-ID: <559804.patch.4b00fc9ef973@nixpkgs.nixlore.dev>
In-Reply-To: <559804@nixpkgs.nixlore.dev>
References: <559804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559804/commits/4b00fc9ef973c874d76510c6230e4cf42aa1c0b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-docling/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-docling/default.nix b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
index 5fc57ee0e5c1..bc215dd09331 100644
--- a/pkgs/development/python-modules/llama-index-readers-docling/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "llama-index-readers-docling";
-  version = "0.4.2";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_docling";
     inherit version;
-    hash = "sha256-mOZtVcvbWkri9SZeWAfGxjgKS9J8uF3sk/O/ydQgj+s=";
+    hash = "sha256-Dlk1ccFQGdvTYWeu6Lhr+vpPHHSHGosTOeW3NF9CQ7o=";
   };
 
   build-system = [ hatchling ];
