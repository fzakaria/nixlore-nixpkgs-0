From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: 2.4.5-unstable-2026-06-11 -> 2.4.6
Date: Thu, 13 Aug 2026 18:42:17 +0000
Message-ID: <552374.patch.159a8deb1d6c@nixpkgs.nixlore.dev>
In-Reply-To: <552374@nixpkgs.nixlore.dev>
References: <552374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552374/commits/159a8deb1d6cb39d933985bb15ec90ebe996e711
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index f2186b511a3a..e10e3057c4fb 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -28,7 +28,7 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "fdroidserver";
-  version = "2.4.5-unstable-2026-06-11";
+  version = "2.4.6";
 
   pyproject = true;
 
