From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] default.nix: point the URL exactly to the release notes
Date: Thu, 23 Oct 2025 06:35:46 +0000
Message-ID: <454790.patch.e133a8ab7858@nixpkgs.nixlore.dev>
In-Reply-To: <454790@nixpkgs.nixlore.dev>
References: <454790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454790/commits/e133a8ab7858299f719fcbce5d0051662a54764f
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/default.nix b/default.nix
index 6f0ded7424bd..ba6b27cf85d7 100644
--- a/default.nix
+++ b/default.nix
@@ -22,7 +22,7 @@ if missingFeatures != [ ] then
           curl -L https://nixos.org/nix/install | sh
 
     For more information, please see the NixOS release notes at
-    https://nixos.org/manual/nixos/stable or locally at
+    https://nixos.org/manual/nixos/stable/release-notes or locally at
     ${toString ./nixos/doc/manual/release-notes}.
 
     If you need further help, see https://nixos.org/nixos/support.html
