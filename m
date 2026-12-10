From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: 1.240.0.6 -> 1.241.1.0
Date: Thu, 10 Dec 2026 06:09:25 +0000
Message-ID: <600177.patch.f1ae524da99d@nixpkgs.nixlore.dev>
In-Reply-To: <600177@nixpkgs.nixlore.dev>
References: <600177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600177/commits/f1ae524da99d41eedfcdfb303aa81ededf8e3774
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json   | 12 ++++++------
 pkgs/by-name/cu/cudatext/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index b0ca349047f3..6d76122d9dbd 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -16,8 +16,8 @@
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.11.23",
-    "hash": "sha256-jQS07GzxbpsFJDyCYZ0xTdp68Wi72u9tDY8sASpO7Rs="
+    "rev": "2026.12.02",
+    "hash": "sha256-Mn1woqKLl0dSTGE92SZMQLrcpsYm4RMQXxZNjTFHgrU="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
@@ -26,13 +26,13 @@
   },
   "EControl": {
     "owner": "Alexey-T",
-    "rev": "2026.11.06",
-    "hash": "sha256-mttr422C13mkkJ07fMbeEA7pzXeb4t3jBzlPg96JFQw="
+    "rev": "2026.12.01",
+    "hash": "sha256-YDN2EhWthyyoh8+rTtp2pcj4fXiSyE1JDLT/PAei8r8="
   },
   "ATSynEdit_Ex": {
     "owner": "Alexey-T",
-    "rev": "2026.11.17",
-    "hash": "sha256-ZkC5SzJ/za5X4xC/YXh+sJlnf/qsoEpEKE1d5JzI8xg="
+    "rev": "2026.11.30",
+    "hash": "sha256-uy+yE5WM8ttAzo/u3NrOATPSJxwH5QwDib06RYeoeRE="
   },
   "Python-for-Lazarus": {
     "owner": "Alexey-T",
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index c58ce8d78460..e87c977aa0e1 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -43,13 +43,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.240.0.6";
+  version = "1.241.1.0";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-mmCn8QUcb+sgC9eUAe3TBXj/B6yCKxZ4o37XAk7H/sw=";
+    hash = "sha256-ekoPaLqQXZaWVO81ygvpx3SscFUCCzTyuaxWBAm0uLo=";
   };
 
   patches = [
