From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.parseque: 0.3.0 -> 0.3.1
Date: Wed, 17 Jun 2026 10:02:01 +0000
Message-ID: <532603.patch.d09e24d5dd3a@nixpkgs.nixlore.dev>
In-Reply-To: <532603@nixpkgs.nixlore.dev>
References: <532603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532603/commits/d09e24d5dd3ae2773d450326ba04b43a504ecf0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/parseque/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/parseque/default.nix b/pkgs/development/rocq-modules/parseque/default.nix
index 1c300cf17e22..5de388d32a89 100644
--- a/pkgs/development/rocq-modules/parseque/default.nix
+++ b/pkgs/development/rocq-modules/parseque/default.nix
@@ -18,12 +18,12 @@ mkRocqDerivation {
       [
         {
           cases = [ (lib.versions.range "9.0" "9.2") ];
-          out = "0.3.0";
+          out = "0.3.1";
         }
       ]
       null;
 
-  release."0.3.0".sha256 = "sha256-W2eenv5Q421eVn2ubbninFmmdT875f3w/Zs7yGHUKP4=";
+  release."0.3.1".sha256 = "sha256-t7nHpHl6E3iXkhMO0A53URmKVpWENjf/VODVXjD9Y1A=";
 
   propagatedBuildInputs = [ stdlib ];
 
