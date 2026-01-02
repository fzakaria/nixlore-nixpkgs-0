From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkchromecast: 2025-12-21 -> debian/0.3.8.1
Date: Fri, 02 Jan 2026 12:06:14 +0000
Message-ID: <476217.patch.0a859ec7a326@nixpkgs.nixlore.dev>
In-Reply-To: <476217@nixpkgs.nixlore.dev>
References: <476217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476217/commits/0a859ec7a32622d1b500ca76ee74020938a44b6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkchromecast/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkchromecast/package.nix b/pkgs/by-name/mk/mkchromecast/package.nix
index 5d95d8c485f1..fcf06c42a34e 100644
--- a/pkgs/by-name/mk/mkchromecast/package.nix
+++ b/pkgs/by-name/mk/mkchromecast/package.nix
@@ -33,7 +33,7 @@ let
 in
 python3Packages.buildPythonApplication {
   pname = "mkchromecast-unstable";
-  version = "2025-12-21";
+  version = "debian/0.3.8.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
