From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker: remove adamcstephens as maintainer
Date: Mon, 29 Sep 2025 13:38:12 +0000
Message-ID: <447181.patch.84c671fc9002@nixpkgs.nixlore.dev>
In-Reply-To: <447181@nixpkgs.nixlore.dev>
References: <447181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447181/commits/84c671fc9002316e5bc3c33bfe874681b19b2cee
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/woodpecker/common.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 036e7283cd1c..e2c7da621116 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -45,7 +45,6 @@ in
     maintainers = with maintainers; [
       ambroisie
       techknowlogick
-      adamcstephens
     ];
   };
 }
