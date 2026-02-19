From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/systems/examples: drop `x86_64-darwin`
Date: Thu, 19 Feb 2026 17:44:15 +0000
Message-ID: <492189.patch.41341de6697f@nixpkgs.nixlore.dev>
In-Reply-To: <492189@nixpkgs.nixlore.dev>
References: <492189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492189/commits/41341de6697fee9b3a29676b90919631dbda197b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 055f727d53c9..ab062f82bce3 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -332,12 +332,6 @@ rec {
     platform = { };
   };
 
-  x86_64-darwin = {
-    config = "x86_64-apple-darwin";
-    xcodePlatform = "MacOSX";
-    platform = { };
-  };
-
   #
   # UEFI
   #
