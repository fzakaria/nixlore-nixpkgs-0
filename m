From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reactivex: 6.1.0 -> 6.1.1
Date: Tue, 24 Nov 2026 14:10:50 +0000
Message-ID: <592585.patch.66ace69a172d@nixpkgs.nixlore.dev>
In-Reply-To: <592585@nixpkgs.nixlore.dev>
References: <592585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592585/commits/66ace69a172d896ad0435b2f01027fa505aa72ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reactivex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reactivex/default.nix b/pkgs/development/python-modules/reactivex/default.nix
index ed005a022924..9a541b7b249c 100644
--- a/pkgs/development/python-modules/reactivex/default.nix
+++ b/pkgs/development/python-modules/reactivex/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reactivex";
-  version = "6.1.0";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ReactiveX";
     repo = "RxPY";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xTbWLbhcLuK0trqKHWcdev5SEvFrW/yMSiPAKRtkCLI=";
+    hash = "sha256-BFQJvLShPfZBXqnNOY0drB6bq5f+BXVZ34zwGBJRr3g=";
   };
 
   build-system = [ hatchling ];
