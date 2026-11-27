From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [26.05] coder (mainline): 2.29.1 -> 2.29.30
Date: Fri, 27 Nov 2026 16:01:36 +0000
Message-ID: <594240.patch.e667bb042183@nixpkgs.nixlore.dev>
In-Reply-To: <594240@nixpkgs.nixlore.dev>
References: <594240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594240/commits/e667bb0421834064cbd04a29eac5c5e9e0a5d077
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coder/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
index f27e0b8ada55..1e739feacadb 100644
--- a/pkgs/by-name/co/coder/package.nix
+++ b/pkgs/by-name/co/coder/package.nix
@@ -24,12 +24,12 @@ let
       };
     };
     mainline = {
-      version = "2.29.1";
+      version = "2.29.30";
       hash = {
-        x86_64-linux = "sha256-LxYADRdkiIsvHBaMy+MtJuUo8p5MLDKDL6pMtHaqokw=";
-        x86_64-darwin = "sha256-OwZpCTjEVzTu4M9jf0vOuTuiyn66qRc/pEO/DLD8pvg=";
-        aarch64-linux = "sha256-hNPimwzopC2Hj8i0I6KJAtvKXANACpmcN+onGvAaMvc=";
-        aarch64-darwin = "sha256-AuNFtvnG40Toll/hmEXeGuV6ZcxfuVuUTFqdtTLXRn8=";
+        x86_64-linux = "sha256-dEV5CMw0LYNKC6QfEOrbzOIeMSHSTdoaMekTXAhIzEE=";
+        x86_64-darwin = "sha256-iXvAycXpiMkdDgTJu4nLEoKWSro4XrD5rBQcqvT4h9E=";
+        aarch64-linux = "sha256-f01pi47SgnLhQd3Seupg5PU5I5Ht0jtxKD1oV4NKaBU=";
+        aarch64-darwin = "sha256-m8S9KL9B4KtyYsinXxsO8FYQaF43oEz3jxIHo8xs50c=";
       };
     };
   };
