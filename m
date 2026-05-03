From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] python3Packages.feedparser: fix changelog
Date: Sun, 03 May 2026 19:00:09 +0000
Message-ID: <516195.patch.b542dca392eb@nixpkgs.nixlore.dev>
In-Reply-To: <516195@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195/commits/b542dca392eb320c698bea8f478eeee5740284fc
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/feedparser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
index 63b58214b3b4..1e461251d8ff 100644
--- a/pkgs/development/python-modules/feedparser/default.nix
+++ b/pkgs/development/python-modules/feedparser/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   meta = {
     description = "Universal feed parser";
     homepage = "https://github.com/kurtmckee/feedparser";
-    changelog = "https://feedparser.readthedocs.io/en/latest/changelog.html";
+    changelog = "https://feedparser.readthedocs.io/en/latest/changelog";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
