From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.options.mkOption: use one-sentence-per-line for `visible` docs
Date: Wed, 10 Sep 2025 13:54:32 +0000
Message-ID: <441782.patch.ba961de6fb0b@nixpkgs.nixlore.dev>
In-Reply-To: <441782@nixpkgs.nixlore.dev>
References: <441782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441782/commits/ba961de6fb0bc63e2bbad5f38f048869911b3493
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index 637188d24d4f..b05e53e4cd46 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -113,7 +113,10 @@ rec {
       : Optional boolean indicating whether the option is for NixOS developers only.
 
       `visible`
-      : Optional boolean indicating whether the option shows up in the manual. Default: true. Use false to hide the option and any sub-options from submodules. Use "shallow" to hide only sub-options.
+      : Optional boolean indicating whether the option shows up in the manual.
+        Use false to hide the option and any sub-options from submodules.
+        Use "shallow" to hide only sub-options.
+        Default: true.
 
       `readOnly`
       : Optional boolean indicating whether the option can be set only once.
