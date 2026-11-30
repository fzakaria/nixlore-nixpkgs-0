From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: 1.238.0.0 -> 1.240.0.6
Date: Mon, 30 Nov 2026 04:13:13 +0000
Message-ID: <595366.patch.05cf216ac6bc@nixpkgs.nixlore.dev>
In-Reply-To: <595366@nixpkgs.nixlore.dev>
References: <595366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595366/commits/05cf216ac6bc5acb16265246d206aee0efad0193
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json   | 24 ++++++++++++------------
 pkgs/by-name/cu/cudatext/package.nix |  4 ++--
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index c2359997c013..b0ca349047f3 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -11,28 +11,28 @@
   },
   "ATFlatControls": {
     "owner": "Alexey-T",
-    "rev": "2026.07.29",
-    "hash": "sha256-X/OQBenh+MC0e7gWQp/AVlyJH+evMFUMH0347GfI6l4="
+    "rev": "2026.11.23",
+    "hash": "sha256-iI7WqOZ72CBQH/jyS3w3aQYbWrNpiz3qJf92py5LHN0="
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.10.28",
-    "hash": "sha256-GrexRlPgeZQ0rbVa+qfIGJ6G+1XMj31cOCAxsSeiigI="
+    "rev": "2026.11.23",
+    "hash": "sha256-jQS07GzxbpsFJDyCYZ0xTdp68Wi72u9tDY8sASpO7Rs="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
-    "rev": "2026.08.19",
-    "hash": "sha256-eMYAphKE3+ezGETm+r0eHWGXXZ5Eqcbo8AsLAyXKrLk="
+    "rev": "2026.11.17",
+    "hash": "sha256-tkpGRL+/YcOMZKoCdXcSy92VEnWN1Z766EY6RWHmF4w="
   },
   "EControl": {
     "owner": "Alexey-T",
-    "rev": "2026.11.02",
-    "hash": "sha256-ZwHwFmIkqNNZH5IWeNo+Ctj9Z320Y4388k1AzsXPzIM="
+    "rev": "2026.11.06",
+    "hash": "sha256-mttr422C13mkkJ07fMbeEA7pzXeb4t3jBzlPg96JFQw="
   },
   "ATSynEdit_Ex": {
     "owner": "Alexey-T",
-    "rev": "2026.08.03",
-    "hash": "sha256-00OWPJv8AucoZtwPstVQFhDsPV5Gu0ipCiBtWHiYw2A="
+    "rev": "2026.11.17",
+    "hash": "sha256-ZkC5SzJ/za5X4xC/YXh+sJlnf/qsoEpEKE1d5JzI8xg="
   },
   "Python-for-Lazarus": {
     "owner": "Alexey-T",
@@ -51,7 +51,7 @@
   },
   "bgrabitmap": {
     "owner": "bgrabitmap",
-    "rev": "v11.6.9",
-    "hash": "sha256-FXD2VHnEEyfuqUNCHCbzQzb+a6zawsKVk5ORxupgqeY="
+    "rev": "v11.7.1",
+    "hash": "sha256-q6a5lCWQ72vZeV5UOcpiH1x6lJVkA+Y54+u+g+jMukw="
   }
 }
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index cc3971269375..c58ce8d78460 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -43,13 +43,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.238.0.0";
+  version = "1.240.0.6";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-+M8p0ddDuNnjaekCjM6OD7wcOwXbLLaY/mFYCWpCD7c=";
+    hash = "sha256-mmCn8QUcb+sgC9eUAe3TBXj/B6yCKxZ4o37XAk7H/sw=";
   };
 
   patches = [
