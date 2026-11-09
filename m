From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlink: 8.6.2 -> 8.6.3
Date: Mon, 09 Nov 2026 12:04:24 +0000
Message-ID: <585415.patch.538e338266d5@nixpkgs.nixlore.dev>
In-Reply-To: <585415@nixpkgs.nixlore.dev>
References: <585415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585415/commits/538e338266d5b05b60aa76edf458f84ef76ec429
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamlink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/streamlink/package.nix b/pkgs/by-name/st/streamlink/package.nix
index 21d6c192dc8b..149094d17bff 100644
--- a/pkgs/by-name/st/streamlink/package.nix
+++ b/pkgs/by-name/st/streamlink/package.nix
@@ -11,12 +11,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamlink";
-  version = "8.6.2";
+  version = "8.6.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-fwLjHpnhoOACKkgYexZGH7pZvV+tdkrUyrTOZUsF7iM=";
+    hash = "sha256-02AqJim2LZNafdwvMdzqd5ezeAZU3My9XD3VtffjgMg=";
   };
 
   patches = [
