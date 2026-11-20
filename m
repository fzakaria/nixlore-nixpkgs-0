From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] high-tide: 1.5.0 -> 1.7.0
Date: Fri, 20 Nov 2026 02:12:58 +0000
Message-ID: <590709.patch.b5b74cfe444e@nixpkgs.nixlore.dev>
In-Reply-To: <590709@nixpkgs.nixlore.dev>
References: <590709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590709/commits/b5b74cfe444ea0b39543d7e95a964fcba5859407
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index 6bdb9521e84e..cf8fd3e526af 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -20,14 +20,14 @@
 
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "high-tide";
-  version = "1.5.0";
+  version = "1.7.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Nokse22";
     repo = "high-tide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uZkXpzRIDzn6wT3GmwNQbtf2/G9ddU13f7iMkj9Qopc=";
+    hash = "sha256-DL0SNxaJefc4167ntX9C08A2bcPfTaN9Ioi1z1Nwf3M=";
   };
 
   nativeBuildInputs = [
