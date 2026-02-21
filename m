From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/guix: remove deprecated Berlin substituter
Date: Sat, 21 Feb 2026 10:48:13 +0000
Message-ID: <492722.patch.733e93b03c1d@nixpkgs.nixlore.dev>
In-Reply-To: <492722@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722/commits/733e93b03c1d77e159d3cabb425112f0de7f84e5
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/guix/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 7d3129875760..7aa6448e8b85 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -144,7 +144,6 @@ in
         default = [
           "https://ci.guix.gnu.org"
           "https://bordeaux.guix.gnu.org"
-          "https://berlin.guix.gnu.org"
         ];
         example = lib.literalExpression ''
           options.services.guix.substituters.urls.default ++ [
@@ -163,7 +162,6 @@ in
         default = [
           "${cfg.package}/share/guix/ci.guix.gnu.org.pub"
           "${cfg.package}/share/guix/bordeaux.guix.gnu.org.pub"
-          "${cfg.package}/share/guix/berlin.guix.gnu.org.pub"
         ];
         defaultText = ''
           The packaged signing keys from {option}`services.guix.package`.
