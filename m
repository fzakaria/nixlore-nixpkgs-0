From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vouch-proxy: 0.50.0 -> 0.51.0
Date: Sun, 06 Dec 2026 01:18:15 +0000
Message-ID: <598157.patch.6a93ec98bc20@nixpkgs.nixlore.dev>
In-Reply-To: <598157@nixpkgs.nixlore.dev>
References: <598157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598157/commits/6a93ec98bc20b097e7cb044479b83acdcca98908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vouch-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/vouch-proxy/package.nix b/pkgs/by-name/vo/vouch-proxy/package.nix
index c19a7bb6e3a8..4f65962a3a81 100644
--- a/pkgs/by-name/vo/vouch-proxy/package.nix
+++ b/pkgs/by-name/vo/vouch-proxy/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vouch-proxy";
-  version = "0.50.0";
+  version = "0.51.0";
 
   src = fetchFromGitHub {
     owner = "vouch";
     repo = "vouch-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-orpiVQUJ66SiWISaO5FxrZlfYlD23ffTi0CHoGnRV78=";
+    hash = "sha256-kmGsbhaqHLw04kyZjXYtlnKtzUF01H/vVt1MLqhghms=";
   };
 
   vendorHash = "sha256-aiwIByM619Ps/xNAVeOsII9XKzMguMF3Pi3phgPtneQ=";
