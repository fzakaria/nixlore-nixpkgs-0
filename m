From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.options.mkOption: clean up `visible` docs
Date: Wed, 10 Sep 2025 13:54:33 +0000
Message-ID: <441782.patch.48ddbb29a121@nixpkgs.nixlore.dev>
In-Reply-To: <441782@nixpkgs.nixlore.dev>
References: <441782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441782/commits/48ddbb29a121b01d304c31009a89f391630f8967
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index b05e53e4cd46..95802fa5c2c5 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -113,7 +113,7 @@ rec {
       : Optional boolean indicating whether the option is for NixOS developers only.
 
       `visible`
-      : Optional boolean indicating whether the option shows up in the manual.
+      : Optional, whether the option and/or sub-options show up in the manual.
         Use false to hide the option and any sub-options from submodules.
         Use "shallow" to hide only sub-options.
         Default: true.
