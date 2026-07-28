From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam27Packages.webdriver: fix version
Date: Tue, 28 Jul 2026 22:48:51 +0000
Message-ID: <546857.patch.9d074ff7814c@nixpkgs.nixlore.dev>
In-Reply-To: <546857@nixpkgs.nixlore.dev>
References: <546857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546857/commits/9d074ff7814c85dca79bc6a0ccbec795ec3b3060
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/webdriver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/webdriver/default.nix b/pkgs/development/beam-modules/webdriver/default.nix
index f8abc24c14ed..c01faa1391e4 100644
--- a/pkgs/development/beam-modules/webdriver/default.nix
+++ b/pkgs/development/beam-modules/webdriver/default.nix
@@ -18,7 +18,7 @@ let
     self:
     stdenv.mkDerivation {
       pname = "webdriver";
-      version = "0.pre+unstable=2015-02-08";
+      version = "0-unstable-2015-02-08";
 
       src = fetchFromGitHub {
         owner = "Quviq";
