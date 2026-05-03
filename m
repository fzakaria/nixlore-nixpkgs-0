From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python3Packages.google-cloud-dns: update homepage and changelog
Date: Sun, 03 May 2026 19:00:14 +0000
Message-ID: <516195.patch.cff193a5c941@nixpkgs.nixlore.dev>
In-Reply-To: <516195@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195/commits/cff193a5c941079964b05b6f246875edb65f5e04
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-dns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-dns/default.nix b/pkgs/development/python-modules/google-cloud-dns/default.nix
index b94f421edd06..c8c78900546d 100644
--- a/pkgs/development/python-modules/google-cloud-dns/default.nix
+++ b/pkgs/development/python-modules/google-cloud-dns/default.nix
@@ -46,8 +46,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Google Cloud DNS API client library";
-    homepage = "https://github.com/googleapis/python-dns";
-    changelog = "https://github.com/googleapis/python-dns/blob/v${version}/CHANGELOG.md";
+    homepage = "https://cloud.google.com/dns";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-dns-v${version}/packages/google-cloud-dns/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
